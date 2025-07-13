import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatelessWidget{

  final List<TaskDataModel> _tasks;

  const TaskBlock({super.key, required List<TaskDataModel> tasks}) : _tasks = tasks;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("26.06.25"),
        for(final TaskDataModel task in _tasks)
          Task(time: task.taskStartTime, description: task.description),
      ],
    );
  }
}