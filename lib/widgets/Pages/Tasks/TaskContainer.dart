import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';

class TaskContainer extends StatelessWidget{
  final TaskModel _model;

  TaskContainer({super.key}) : _model = TaskModel();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.all(15),
        child: FutureBuilder<List<TaskDataModel>>(
          future: _model.getTasks(),
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return CircularProgressIndicator();
            }
            if(snapshot.hasError){
              return Text("Error");
            }
            final tasks = snapshot.data!;

            final Map<DateTime, List<TaskDataModel>> groupedTasks = {};

            for (final task in tasks) {
              final date = DateTime(task.taskStartTime.year, task.taskStartTime.month, task.taskStartTime.day);
              groupedTasks.putIfAbsent(date, () => []).add(task);
            }
            return ListView(
              children: [
                for (final date in groupedTasks.keys.toList())
                  TaskBlock(tasks: groupedTasks[date]!, taskController: TaskController()),
              ],
            );
          }
        ),
      )
    );
  }
}