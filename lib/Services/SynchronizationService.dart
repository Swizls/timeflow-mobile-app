import 'dart:convert';

import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/FileServices/IFileService.dart';
import 'package:fabro_timer/Services/FileServices/SharedPreferencesService.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:http/http.dart' as http;

import '../DataModels/TaskDataModel.dart';
import '../Globals.dart';
import 'AuthenticationService.dart';

class SynchronizationService implements IService{
  SynchronizationService(this._taskModel, this._prefsService, this._jsonFileService);

  final TaskModel _taskModel;
  final SharedPreferencesService _prefsService;
  final IFileService _jsonFileService;

  Future<bool> sync({bool forceSync = false}) async{
    List<TaskData> tasks = await _taskModel.getTasks();
    bool result = false;

    result = await _syncTaskDataWithServer(tasks, forceSync, result);

    await _syncLocalDeletedTasksWithServer();

    return result;
  }

  Future<bool> _syncTaskDataWithServer(List<TaskData> tasks, bool forceSync, bool result) async {
    for(TaskData task in tasks){
      if(task.isSynced && forceSync == false)
        continue;

      Map<String, String?> data = {
          "id" : task.uuid,
          "description" : task.description,
          "taskStartedAt" : task.taskStartTime.toUtc().toIso8601String(),
          "taskEndedAt" : task.taskEndTime.toUtc().toIso8601String(),
          "employeeID": await _prefsService.read<String>(key: AuthenticationService.EMPLOYEE_ID_KEY),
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

  Future<void> _syncLocalDeletedTasksWithServer() async {
    List<dynamic> deletedTasksUuids = await _jsonFileService.read<List<dynamic>>(filename: TaskController.DELETED_TASKS_FILENAME, key: TaskController.DELETED_TASKS_KEY) ?? [];
    List<dynamic> successfullyDeletedTasksUuids = [];

    for(var taskUuid in deletedTasksUuids){
      var response = await http.delete(Uri.parse("${Globals.ApiUrl}/tasks/$taskUuid"));

      if(response.statusCode == 200 || response.statusCode == 404)
        successfullyDeletedTasksUuids.add(taskUuid);
    }

    deletedTasksUuids.removeWhere((element) => successfullyDeletedTasksUuids.contains(element));

    await _jsonFileService.write<List<dynamic>>(deletedTasksUuids, filename: TaskController.DELETED_TASKS_FILENAME, key: TaskController.DELETED_TASKS_KEY);

  }

  Future<bool> _editTaskOnServer(Map<String, String?> data) async{
    String? uuid = data['id'];

    data.remove('employeeID');
    data.remove('id');

    var body = jsonEncode(data);

    var response = await http.put(Uri.parse("${Globals.ApiUrl}/tasks/$uuid"),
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