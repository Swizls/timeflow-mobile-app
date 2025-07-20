import 'dart:async';

class TaskData{
  final int id;
  final String description;
  final DateTime taskStartTime;
  final DateTime taskEndTime;

  Duration get duration => taskEndTime.difference(taskStartTime);

  const TaskData({required this.id, required this.description, required this.taskStartTime, required this.taskEndTime});

  Map<String, Object?> toMap(){
    return {'id': id, 'description': description, 'taskStartTime': taskStartTime.millisecondsSinceEpoch, 'taskEndTime': taskEndTime.millisecondsSinceEpoch};
  }

  static FutureOr<TaskData> fromMap(Map<String, Object?> value) {
    return TaskData(
      id: value['id'] as int,
      description: value['description'] as String,
      taskStartTime: DateTime.fromMillisecondsSinceEpoch(value['taskStartTime'] as int),
      taskEndTime: DateTime.fromMillisecondsSinceEpoch(value['taskEndTime'] as int),
    );
  }
}