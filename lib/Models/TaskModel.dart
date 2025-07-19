import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/DatabaseController.dart';

class TaskModel{
  void saveTime(String description, DateTime taskStartTime, DateTime taskEndTime) async{
      var data = TaskData(id: 0, description: description, taskStartTime: taskStartTime, taskEndTime: taskEndTime);
      DatabaseController.insertTask(dataModel: data);
  }
    
  Future<List<TaskData>> getTasks() async {
    return await DatabaseController.getAllTasks();
  }

  void deleteTask(int id){
    DatabaseController.deleteTask(id: id);
  }

  void editTask(TaskData data){
    DatabaseController.editTask(dataModel: data);
  }
}