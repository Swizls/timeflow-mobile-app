import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatelessWidget{

  final List<TaskDataModel> _tasks;
  final TextStyle style = TextStyle(fontSize: 24);

  TaskBlock({super.key, required List<TaskDataModel> tasks}) :
        _tasks = tasks;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22.0),
      ),
      elevation: 12.0,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
              padding: EdgeInsets.all(10),
              child: Text("26.06.25", style: style,)
          ),
          for(final TaskDataModel task in _tasks)
            Task(task: task),
        ],
      ),
    );
  }
}