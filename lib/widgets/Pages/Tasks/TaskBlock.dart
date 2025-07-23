import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

import 'TaskContainer.dart';

class TaskBlock extends StatefulWidget {
  static const int SALARY_RATE = 8;

  List<TaskData> tasks;
  final TaskController taskController;
  final DateTime taskBlockDate;

  TaskBlock({super.key, required this.tasks, required this.taskController})
    : taskBlockDate = tasks[0].taskStartTime;

  @override
  State<TaskBlock> createState() => _TaskBlockState();
}

class _TaskBlockState extends State<TaskBlock> {
  final TextStyle style = TextStyle(fontSize: 24);

  double dayCountedHours = 0;

  @override
  Widget build(BuildContext context) {
    TaskController controller = TaskContainer.of(
      context,
    ).taskController;

    controller.onDeleteListeners.add(onTaskDelete);
    controller.onTaskAdd.add(onTaskAdd);

    dayCountedHours = _countDayHours();
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Material(
        color: Colors.white10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.0),
        ),
        elevation: 12.0,
        clipBehavior: Clip.antiAlias,
        child: _blockContent(),
      ),
    );
  }

  double _countDayHours() {
    double hours = 0;

    DateTime startHour = widget.tasks
        .map((task) => task.taskStartTime)
        .reduce((a, b) => a.isBefore(b) ? a : b);

    DateTime lastHour = widget.tasks
        .map((task) => task.taskEndTime)
        .reduce((a, b) => b.isAfter(a) ? b : a);

    return lastHour.difference(startHour).inMinutes / 60;
  }

  void _deleteTask(int taskID) {
    TaskContainer.of(context).taskController.deleteTask(taskID);
  }

  void _addTask() {
    var data = TaskData(description: "test", taskStartTime: DateTime.now(), taskEndTime: DateTime.now());
    TaskContainer.of(context).taskController.addTask(data);
  }

  //CALLBACKS

  void onTaskAdd() async {
    widget.tasks = await TaskContainer.of(context).taskController.getTasksByDate(widget.taskBlockDate);
    setState(() {});
  }

  void onTaskDelete(int value) {
    if (!widget.tasks.any((task) => task.id == value)) {
      return;
    }

    setState(() {
      widget.tasks.removeWhere((task) => task.id == value);
    });
  }

  //WIDGETS

  Widget _blockHeader() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(TimeHelper.DateToString(widget.taskBlockDate), style: style),
              IconButton(
                icon: Icon(Icons.add),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Color(0xFF3A3A3A)),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                  padding: WidgetStateProperty.all(EdgeInsets.all(10)),
                  shape: WidgetStateProperty.all(CircleBorder()),
                ),
                onPressed: _addTask,
              ),
              Row(
                children: [
                  Text("${dayCountedHours.toStringAsFixed(1)}hr"),
                  SizedBox(width: 10),
                  Text(
                    "(${(TaskBlock.SALARY_RATE * dayCountedHours).toStringAsFixed(2)} \u{20AC})",
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _blockContent() {
    List<Widget> widgets = [];

    widgets.add(_blockHeader());

    for (TaskData task in widget.tasks) {
      TaskWidget taskWidget = TaskWidget(task: task, onDelete: _deleteTask);
      TaskContainer.of(context).taskController.taskWidgets.add(taskWidget);
      widgets.add(taskWidget);
    }

    return Column(children: widgets);
  }
}
