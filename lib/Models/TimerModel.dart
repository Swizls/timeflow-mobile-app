import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/DatabaseController.dart';

class TimerModel{
  void saveTime(String description, int seconds, int minutes, int hours) async{
    var data = TaskDataModel(id: 0, description: description, dateTime: DateTime.now());
    DatabaseController.insertTask(dataModel: data);

    var tasks = await DatabaseController.getAllTasks();
    for(var task in tasks){
      print(task.toMap());
    }
  }
}