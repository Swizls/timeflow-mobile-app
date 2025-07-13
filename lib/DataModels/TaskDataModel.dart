class TaskDataModel{
  final int id;
  final String description;
  final DateTime dateTime;

  const TaskDataModel({required this.id, required this.description, required this.dateTime});

  Map<String, Object?> toMap(){
    return {'id': id, 'description': description, 'date': dateTime.millisecondsSinceEpoch};
  }
}