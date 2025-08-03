import 'dart:async';

class TaskData{
  final int? id;
  String description;
  DateTime taskStartTime;
  DateTime taskEndTime;
  bool isSynced;

  Duration get duration => taskEndTime.difference(taskStartTime);

  TaskData({this.id, required this.description, required this.taskStartTime, required this.taskEndTime, required this.isSynced});
  TaskData.empty() :
    id = null,
    description = '',
    taskStartTime = DateTime.now(),
    taskEndTime = DateTime.now(),
    isSynced = false;

  Map<String, Object?> toMap(){
    return {
      'id': id,
      'description': description,
      'taskStartTime': taskStartTime.millisecondsSinceEpoch,
      'taskEndTime': taskEndTime.millisecondsSinceEpoch,
      'isSynced': isSynced ? 1 : 0
    };
  }

  static FutureOr<TaskData> fromMap(Map<String, Object?> value) {
    return TaskData(
      id: value['id'] as int,
      description: value['description'] as String,
      taskStartTime: DateTime.fromMillisecondsSinceEpoch(value['taskStartTime'] as int),
      taskEndTime: DateTime.fromMillisecondsSinceEpoch(value['taskEndTime'] as int),
      isSynced: value['isSynced'] as bool,
    );
  }
}