import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:uuid/uuid.dart';

import 'DataModels/TaskDataModel.dart';

class DatabaseController{
  static late Database _database;

  Future<void> create() async {
    WidgetsFlutterBinding.ensureInitialized();

    _database = await openDatabase(
      join(await getDatabasesPath(), 'fabroTracker.db'),
      onCreate: (db, version) async {
        var batch = db.batch();
        _createTaskTableV3(batch);
        batch.commit();
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        print('$oldVersion');
        var batch = db.batch();
        if(oldVersion == 1){
          _updateTaskTableFromV1ToV2(batch);
        }
        if(oldVersion == 2){
          _updateTaskTableFromV2ToV3(batch);
        }

        await batch.commit();
      },
      version: 3,
    );
  }

  void _createTaskTableV3(Batch batch) {
    batch.execute("CREATE TABLE tasks(id INTEGER PRIMARY KEY, uuid TEXT UNIQUE NOT NULL, description TEXT, taskStartTime DATE, taskEndTime DATE DEFAULT CURRENT_TIMESTAMP, isSynced BOOLEAN DEFAULT FALSE)");
  }

  void _updateTaskTableFromV1ToV2(Batch batch){
    batch.execute("ALTER TABLE tasks ADD COLUMN isSynced BOOLEAN DEFAULT FALSE");
  }

  void _updateTaskTableFromV2ToV3(Batch batch){
    batch.execute("ALTER TABLE tasks RENAME TO tasks_old");
    batch.execute("CREATE TABLE tasks(id INTEGER PRIMARY KEY, uuid TEXT UNIQUE NOT NULL, description TEXT, taskStartTime DATE, taskEndTime DATE DEFAULT CURRENT_TIMESTAMP, isSynced BOOLEAN DEFAULT FALSE)");
    batch.execute("""
    INSERT INTO tasks (id, uuid, description, taskStartTime, taskEndTime, isSynced)
    SELECT 
      id, 
      LOWER(HEX(RANDOMBLOB(16))),
      description,
      taskStartTime,
      taskEndTime,
      isSynced
    FROM tasks_old
  """);
    batch.execute("DROP TABLE tasks_old");
  }

  static Future<void> insertTask({required TaskData dataModel}) async {
    var mappedData = dataModel.toMap();
    mappedData.remove("id");
    await _database.insert('tasks', mappedData, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<TaskData>> getAllTasks() async {
    final List<Map<String, Object?>> taskMaps = await _database.query('tasks');
    return [
      for (final {'id': id as int, 'uuid': uuid as String, 'description': description as String, 'taskStartTime': taskStartTime as int, 'taskEndTime': taskEndTime as int, 'isSynced': isSynced as int}
      in taskMaps)
        TaskData(
            id: id,
            uuid: uuid,
            description: description,
            taskStartTime: DateTime.fromMillisecondsSinceEpoch(taskStartTime),
            taskEndTime: DateTime.fromMillisecondsSinceEpoch(taskEndTime),
            isSynced: isSynced == 1 ? true : false
        )
    ];
  }

  static Future<List<TaskData>> getTaskByDate(DateTime date) async{
    var taskMaps = await _database.query('tasks', where: 'taskStartTime = ?', whereArgs: [date], orderBy: 'taskStartTime');
    return [
      for (final {'id': id as int, 'description': description as String, 'taskStartTime': taskStartTime as int, 'taskEndTime': taskEndTime as int, 'isSynced': isSynced as bool}
      in taskMaps)
      TaskData(
          id: id,
          description: description,
          taskStartTime: DateTime.fromMillisecondsSinceEpoch(taskStartTime),
          taskEndTime: DateTime.fromMillisecondsSinceEpoch(taskEndTime),
          isSynced: isSynced,
      )
    ];
  }

  static Future<void> deleteTask({required int id}) async {
    await _database.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> editTask({required TaskData dataModel}) async {
    var mappedData = dataModel.toMap();
    mappedData.addAll({'id': dataModel.id});
    _database.update('tasks', mappedData, where: 'id = ?', whereArgs: [dataModel.id]);
  }

  static Future<TaskData> getTask(int id) async {
    return await _database.query('tasks', where: 'id = ?', whereArgs: [id]).then((value) => TaskData.fromMap(value[0]));
  }
}