import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatefulWidget {
  static const int SALARY_RATE_PER_HOUR = 8;
  static const int WORK_START_HOUR = 8;

  final List<TaskData> tasks;
  final TaskController taskController;
  final DateTime taskBlockDate;

  TaskBlock({super.key, required this.tasks, required this.taskController})
    : taskBlockDate = DateTime(tasks[0].taskStartTime.year, tasks[0].taskStartTime.month, tasks[0].taskStartTime.day, WORK_START_HOUR);

  @override
  State<TaskBlock> createState() => _TaskBlockState();
}

class _TaskBlockState extends State<TaskBlock> {
  final TextStyle style = TextStyle(fontSize: 24);

  double dayCountedHours = 0;

  @override
  void dispose() {
    super.dispose();
    widget.taskController.onDeleteListeners.remove(onTaskDelete);
  }

  @override
  Widget build(BuildContext context) {
    widget.taskController.onDeleteListeners.add(onTaskDelete);
    widget.taskController.onTaskAdd.add(onTaskAdd);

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
    if(widget.tasks.isEmpty)
      return 0;

    DateTime startHour = widget.tasks
        .map((task) => task.taskStartTime)
        .reduce((a, b) => a.isBefore(b) ? a : b);

    DateTime lastHour = widget.tasks
        .map((task) => task.taskEndTime)
        .reduce((a, b) => b.isAfter(a) ? b : a);

    return lastHour.difference(startHour).inMinutes / 60;
  }

  void _deleteTask(int taskID) => widget.taskController.deleteTask(taskID);

  void _addTask() => widget.taskController.showTaskAddDialog(context, widget.taskBlockDate);

  //CALLBACKS

  void onTaskAdd() async {
    widget.tasks.addAll(await widget.taskController.getTasksByDate(widget.taskBlockDate));
    setState(() {
      dayCountedHours = _countDayHours();
    });
  }

  void onTaskDelete(int value) {
    if (!widget.tasks.any((task) => task.id == value))
      return;

    setState(() {
      dayCountedHours = _countDayHours();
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
              Text(TimeHelper.dateToString(widget.taskBlockDate), style: style),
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
                    "(${(TaskBlock.SALARY_RATE_PER_HOUR * dayCountedHours).toStringAsFixed(2)} \u{20AC})",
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
      TaskWidget taskWidget = TaskWidget(task: task, taskController: widget.taskController, onDelete: _deleteTask);
      widget.taskController.taskWidgets.add(taskWidget);
      widgets.add(taskWidget);
    }

    return SingleChildScrollView(child: Column(children: widgets));
  }
}
