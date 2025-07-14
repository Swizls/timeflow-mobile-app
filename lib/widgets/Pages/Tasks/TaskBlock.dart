import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatelessWidget{

  final List<TaskDataModel> _tasks;
  final TextStyle style = TextStyle(fontSize: 24);
  String taskBlockDate = "26.06.25";

  TaskBlock({super.key, required List<TaskDataModel> tasks}) :
        _tasks = tasks,
        taskBlockDate = tasks[0].taskStartTime.day.toString().padLeft(2, "0") + "." + tasks[0].taskStartTime.month.toString().padLeft(2, "0") + "." + tasks[0].taskStartTime.year.toString().padRight(2, "0");

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Material(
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
                child: Text(taskBlockDate, style: style,)
            ),
            for(final TaskDataModel task in _tasks)
              Task(task: task),
          ],
        ),
      ),
    );
  }
}