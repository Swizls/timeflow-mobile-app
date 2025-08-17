import 'dart:async';

import 'package:uuid/uuid.dart';

class TaskData{
  final int? id;
  String? uuid;
  String description;
  DateTime taskStartTime;
  DateTime taskEndTime;
  bool isSynced;

  Duration get duration => taskEndTime.difference(taskStartTime);

  TaskData({this.id, this.uuid, required this.description, required this.taskStartTime, required this.taskEndTime, required this.isSynced}){
    uuid ??= Uuid().v1();
  }
  TaskData.empty() :
    id = null,
    uuid = Uuid().v1(),
    description = '',
    taskStartTime = DateTime.now(),
    taskEndTime = DateTime.now(),
    isSynced = false;

  Map<String, Object?> toMap(){
    return {
      'id': id,
      'uuid': uuid,
      'description': description,
      'taskStartTime': taskStartTime.millisecondsSinceEpoch,
      'taskEndTime': taskEndTime.millisecondsSinceEpoch,
      'isSynced': isSynced ? 1 : 0
    };
  }

  static FutureOr<TaskData> fromMap(Map<String, Object?> value) {
    return TaskData(
      id: value['id'] as int,
      uuid: value['uuid'] as String,
      description: value['description'] as String,
      taskStartTime: DateTime.fromMillisecondsSinceEpoch(value['taskStartTime'] as int),
      taskEndTime: DateTime.fromMillisecondsSinceEpoch(value['taskEndTime'] as int),
      isSynced: value['isSynced'] == 1 ? true : false,
    );
  }
}