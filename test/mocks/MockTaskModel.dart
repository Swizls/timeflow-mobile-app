import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';

class MockTaskModel extends TaskModel {
  List<TaskData> tasks = [];

  @override
  Future<bool> saveTask(TaskData data) async {
    tasks.add(data);
    return true;
  }

  @override
  Future<TaskData> getTask(int id) async => tasks.firstWhere((element) => element.id == id);

  @override
  Future<List<TaskData>> getTasks() async => tasks;

  @override
  Future<void> deleteTask(int id) async => tasks.removeWhere((element) => element.id == id);
}