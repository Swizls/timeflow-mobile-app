import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/DatabaseController.dart';

class TimerModel{
  void saveTime(String description, Duration duration) async{
      var data = TaskDataModel(id: 0, description: description, taskStartTime: DateTime.now());
      DatabaseController.insertTask(dataModel: data);
  }
    
  Future<List<TaskDataModel>> getTasks() async {
    return await DatabaseController.getAllTasks();
  }
}