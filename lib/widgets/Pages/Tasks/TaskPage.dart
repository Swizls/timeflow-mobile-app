import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskContainer.dart';
import 'package:flutter/material.dart';

import '../../../DataModels/TaskDataModel.dart';

class TaskPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) => TaskContainer(
    child: Container(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: FutureBuilder<List<TaskData>>(
              future: TaskModel().getTasks(),
              builder: (context, snapshot){
                if(snapshot.connectionState == ConnectionState.waiting){
                  return CircularProgressIndicator();
                }
                if(snapshot.hasError){
                  return Text("Error");
                }
                final tasks = snapshot.data!;

                final Map<DateTime, List<TaskData>> groupedTasks = {};

                for (final task in tasks) {
                  final date = DateTime(task.taskStartTime.year, task.taskStartTime.month, task.taskStartTime.day);
                  groupedTasks.putIfAbsent(date, () => []).add(task);
                }
                return ListView(
                  children: _createTaskBlocks(groupedTasks, context),
                );
              }
          ),
        )
    ),
  );

  List<Widget> _createTaskBlocks(Map<DateTime, List<TaskData>> groupedTasks, BuildContext context) {
    return [
      for (final date in groupedTasks.keys.toList())
        TaskBlock(tasks: groupedTasks[date]!, taskController:  TaskContainer.of(context).taskController),
    ];
  }
}