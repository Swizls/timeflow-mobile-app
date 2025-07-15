import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'DataModels/TaskDataModel.dart';

class DatabaseController{
  static late Database _database;
  String createQuery =
  "CREATE TABLE tasks(id INTEGER PRIMARY KEY, description TEXT, taskStartTime DATE, taskEndTime DATE DEFAULT CURRENT_TIMESTAMP)";

  Future<void> create() async {
    WidgetsFlutterBinding.ensureInitialized();

    _database = await openDatabase(
      join(await getDatabasesPath(), 'fabroTracker.db'),
      onCreate: (db, version) {
        return db.execute(createQuery);
      },
      version: 1,
    );

    print("Database is initialized");
  }

  static Future<void> insertTask({required TaskDataModel dataModel}) async {
    var mappedData = dataModel.toMap();
    await _database.insert('tasks', mappedData, conflictAlgorithm: ConflictAlgorithm.replace);
    print("Task inserted; ${mappedData}");
  }

  static Future<List<TaskDataModel>> getAllTasks() async {
    final List<Map<String, Object?>> taskMaps = await _database.query('tasks');
    return [
      for (final {'id': id as int, 'description': description as String, 'taskStartTime': taskStartTime as int, 'taskEndTime': taskEndTime as int}
      in taskMaps)
        TaskDataModel(
            id: id,
            description: description,
            taskStartTime: DateTime.fromMillisecondsSinceEpoch(taskStartTime),
            taskEndTime: DateTime.fromMillisecondsSinceEpoch(taskEndTime)
        )
    ];
  }

  static Future<List<TaskDataModel>> getTaskByDate(DateTime date) async{
    var taskMaps = await _database.query('tasks', where: 'taskStartTime = ?', whereArgs: [date], orderBy: 'taskStartTime');
    return [
      for (final {'id': id as int, 'description': description as String, 'taskStartTime': taskStartTime as int, 'taskEndTime': taskEndTime as int}
      in taskMaps)
      TaskDataModel(
          id: id,
          description: description,
          taskStartTime: DateTime.fromMillisecondsSinceEpoch(taskStartTime),
          taskEndTime: DateTime.fromMillisecondsSinceEpoch(taskEndTime)
      )
    ];
  }

  static void deleteTask({required int id}) {
    _database.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}