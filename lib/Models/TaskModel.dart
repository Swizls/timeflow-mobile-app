import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/DatabaseController.dart';

class TaskModel{
  void saveTime(String description, DateTime taskStartTime, DateTime taskEndTime) async{
      var data = TaskData(id: 0, description: description, taskStartTime: taskStartTime, taskEndTime: taskEndTime);
      DatabaseController.insertTask(dataModel: data);
  }

  Future<TaskData> getTask(int id) async{
    return await DatabaseController.getTask(id);
  }
    
  Future<List<TaskData>> getTasks() async {
    return await DatabaseController.getAllTasks();
  }

  Future<void> deleteTask(int id) async{
    await DatabaseController.deleteTask(id: id);
  }

  Future<void> editTask(TaskData data) async{
    await DatabaseController.editTask(dataModel: data);
  }
}