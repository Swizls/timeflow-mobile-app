import 'dart:convert';

import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/Services/SharedPreferencesService.dart';
import 'package:http/http.dart' as http;

import '../DataModels/TaskDataModel.dart';
import '../Globals.dart';
import 'AuthenticationService.dart';

class SynchronizationService extends IService{
  SynchronizationService(this._taskModel);

  final TaskModel _taskModel;

  Future<void> sync() async{
    List<TaskData> tasks = await _taskModel.getTasks();

    for(TaskData task in tasks){
      if(!task.isSynced){
        var data = {
            "id" : task.id,
            "description" : task.description,
            "taskStartedAt" : task.taskStartTime.toUtc().toIso8601String(),
            "taskEndedAt" : task.taskEndTime.toUtc().toIso8601String(),
            "employeeID": ServiceLocator.get<SharedPreferencesService>().getValueByKey<String>(AuthenticationService.EMPLOYEE_ID_KEY),
        };

        var body = jsonEncode(data);

        var response = await http.post(Uri.parse("${Globals.ApiUrl}/tasks"), headers: {'Content-Type': 'application/json'}, body: body);

        if(response.statusCode == 200) {
          task.isSynced = true;
          await _taskModel.editTask(task);
        }
        else{
          print(response.body);
          print(response.statusCode);
          print(Uri.parse("${Globals.ApiUrl}/tasks"));
          print(Globals.ApiUrl);
        }
      }
    }
  }
}