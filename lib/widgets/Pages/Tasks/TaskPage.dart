import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskContainer.dart';
import 'package:flutter/material.dart';

import '../../../DataModels/TaskDataModel.dart';
import '../../../Services/SalaryService.dart';
import '../../../Services/ServiceLocator.dart';

class TaskPage extends StatefulWidget{
  final TaskController taskController;

  const TaskPage({super.key, required this.taskController});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> with AutomaticKeepAliveClientMixin {
  List<TaskBlock> taskBlocks = [];

  @override
  void initState() {
    super.initState();
    widget.taskController.onDeleteListeners.add(onTaskDelete);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return TaskContainer(
      taskController: widget.taskController,
      child: Padding(
        padding: EdgeInsets.all(15),
        child: FutureBuilder<List<TaskData>>(
            future: TaskModel().getTasks(),
            builder: (context, snapshot){
              if(snapshot.connectionState == ConnectionState.waiting){
                return CircularProgressIndicator();
              }
              if(snapshot.hasError){
                return Text("Tasks not found.\nError: ${snapshot.error}\nStackTrace: ${snapshot.stackTrace}");
              }
              final tasks = snapshot.data!;

              final Map<DateTime, List<TaskData>> groupedTasks = {};

              for (final task in tasks) {
                final date = DateTime(task.taskStartTime.year, task.taskStartTime.month, task.taskStartTime.day);
                groupedTasks.putIfAbsent(date, () => []).add(task);
              }

              taskBlocks = _createTaskBlocks(groupedTasks, context);
              taskBlocks.sort((a, b) => b.taskBlockDate.compareTo(a.taskBlockDate));

              return ListView(
                children: taskBlocks,
              );
            }
        ),
      ),
    );
  }

  void onTaskDelete(int value) {
    setState(() {
      for(TaskBlock block in taskBlocks){
        if(block.tasks.any((element) => element.id != value))
          continue;

        if(block.tasks.isNotEmpty)
          continue;

        taskBlocks.remove(block);
      }
    });
  }

  @override
  bool get wantKeepAlive => true;

  List<TaskBlock> _createTaskBlocks(Map<DateTime, List<TaskData>> groupedTasks, BuildContext context) {
    return [
      for (final date in groupedTasks.keys.toList())
        TaskBlock(tasks: groupedTasks[date]!, taskController:  widget.taskController, salaryService:  ServiceLocator.get<SalaryService>()),
    ];
  }
}