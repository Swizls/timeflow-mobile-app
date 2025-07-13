import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/DatabaseController.dart';

class TimerModel{
  void saveTime(String description, DateTime taskStartTime, DateTime taskEndTime) async{
      var data = TaskDataModel(id: 0, description: description, taskStartTime: taskStartTime, taskEndTime: taskEndTime);
      DatabaseController.insertTask(dataModel: data);
  }
    
  Future<List<TaskDataModel>> getTasks() async {
    return await DatabaseController.getAllTasks();
  }
}