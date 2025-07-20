import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';

class TaskContainer extends StatelessWidget{
  const TaskContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final taskController = TaskController();
    return Container(
      child: Padding(
        padding: EdgeInsets.all(15),
        child: FutureBuilder<List<TaskData>>(
          future: taskController.getTasks(),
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
              children: _createTaskBlocks(groupedTasks, taskController),
            );
          }
        ),
      )
    );
  }

  List<Widget> _createTaskBlocks(Map<DateTime, List<TaskData>> groupedTasks, TaskController taskController) {
    return [
      for (final date in groupedTasks.keys.toList())
        TaskBlock(tasks: groupedTasks[date]!, taskController: taskController),
    ];
  }
}