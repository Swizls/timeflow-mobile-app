class TaskDataModel{
  final int id;
  final String description;
  final DateTime taskStartTime;

  const TaskDataModel({required this.id, required this.description, required this.taskStartTime});

  Map<String, Object?> toMap(){
    return {'description': description, 'date': taskStartTime.millisecondsSinceEpoch};
  }
}