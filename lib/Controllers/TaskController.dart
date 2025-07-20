import 'package:fabro_timer/Models/TaskModel.dart';
import '../DataModels/TaskDataModel.dart';
import '../widgets/Pages/Tasks/Task.dart';

class TaskController{
  final TaskModel _model;

  List<TaskWidget> taskWidgets = [];

  TaskController() : _model = TaskModel();

  Future<TaskData> getTask(int id) async {
    return await _model.getTask(id);
  }

  Future<List<TaskData>> getTasks() async {
    return await _model.getTasks();
  }

  void deleteTask(int id){
    _model.deleteTask(id);
    taskWidgets.removeWhere((element) => element.task.id == id);
  }

  void editTask(TaskData editedTask) async{
    await _model.editTask(editedTask);
    TaskWidget widget = taskWidgets.where((e) => e.task.id == editedTask.id).first;
    widget.updateState?.call();
  }
}