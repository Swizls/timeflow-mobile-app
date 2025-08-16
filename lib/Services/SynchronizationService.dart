import 'dart:convert';

import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:http/http.dart' as http;

import '../DataModels/TaskDataModel.dart';
import '../Globals.dart';
import 'AuthenticationService.dart';
import 'FileServices/IFileService.dart';

class SynchronizationService implements IService{
  SynchronizationService(this._taskModel, this._fileService);

  final TaskModel _taskModel;
  final IFileService _fileService;

  Future<bool> sync({bool forceSync = false}) async{
    List<TaskData> tasks = await _taskModel.getTasks();
    bool result = false;

    for(TaskData task in tasks){
      if(task.isSynced && forceSync == false)
        continue;

      Map<String, String?> data = {
          "id" : task.uuid,
          "description" : task.description,
          "taskStartedAt" : task.taskStartTime.toUtc().toIso8601String(),
          "taskEndedAt" : task.taskEndTime.toUtc().toIso8601String(),
          "employeeID": await _fileService.read<String>(key: AuthenticationService.EMPLOYEE_ID_KEY),
      };

      if(await _doesTaskExistOnServer(data)) {
        result = await _editTaskOnServer(data);
      }
      else{
        result = await _createTaskOnServer(data);
      }

      if(result){
        task.isSynced = true;
        _taskModel.editTask(task);
      }
    }

    return result;
  }

  Future<bool> _editTaskOnServer(Map<String, String?> data) async{
    data.remove('employeeID');
    var body = jsonEncode(data);

    var response = await http.put(Uri.parse("${Globals.ApiUrl}/tasks/${data['id']}"),
        headers: {'Content-Type': 'application/json'},
        body: body);

    if(response.statusCode != 204){
      printResponse(response);
      return false;
    }
    return true;
  }

  Future<bool> _createTaskOnServer(Map<String, String?> data) async{
    var body = jsonEncode(data);

    var response = await http.post(Uri.parse("${Globals.ApiUrl}/tasks"),
        headers: {'Content-Type': 'application/json'},
        body: body);

    if(response.statusCode != 200){
      printResponse(response);
      return false;
    }
    return true;
  }

  Future<bool> _doesTaskExistOnServer(Map<String, String?> data) async{
    var response = await http.get(Uri.parse("${Globals.ApiUrl}/tasks/${data['id']}"));

    return response.statusCode == 200;
  }

  void printResponse(http.Response response){
    print(response.body);
    print(response.statusCode);
    print(Uri.parse("${Globals.ApiUrl}/tasks"));
    print(Globals.ApiUrl);
  }
}