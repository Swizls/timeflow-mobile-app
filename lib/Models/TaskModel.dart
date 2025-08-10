import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/DatabaseController.dart';

class TaskModel{
  Future<bool> saveTask(TaskData data) async {
    await DatabaseController.insertTask(dataModel: data);
    return true;
  }

  Future<TaskData> getTask(int id) async => await DatabaseController.getTask(id);
    
  Future<List<TaskData>> getTasks() async => await DatabaseController.getAllTasks();

  Future<void> deleteTask(int id) async => await DatabaseController.deleteTask(id: id);

  Future<void> editTask(TaskData data) async => await DatabaseController.editTask(dataModel: data);
}