class TaskDataModel{
  final int id;
  final String description;
  final DateTime taskStartTime;
  final DateTime taskEndTime;

  Duration get duration => taskEndTime.difference(taskStartTime);

  const TaskDataModel({required this.id, required this.description, required this.taskStartTime, required this.taskEndTime});

  Map<String, Object?> toMap(){
    return {'description': description, 'taskStartTime': taskStartTime.millisecondsSinceEpoch, 'taskEndTime': taskEndTime.millisecondsSinceEpoch};
  }
}