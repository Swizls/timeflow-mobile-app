import 'package:fabro_timer/Models/TaskModel.dart';

class TaskController{
  final TaskModel _model;

  TaskController() :
      _model = TaskModel();

  void deleteTask(int id){
    _model.deleteTask(id);
  }
}