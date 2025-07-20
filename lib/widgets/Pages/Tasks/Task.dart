import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../DataModels/TaskDataModel.dart';

class TaskWidget extends StatefulWidget {
  TaskData task;
  final TaskBlock taskBlock;

  String timeText;
  String description;
  final ValueChanged<int> _onDeleteCallback;

  VoidCallback? updateState;

  TaskWidget({super.key, required this.task, required this.taskBlock, required ValueChanged<int> onDelete})
    : _onDeleteCallback = onDelete,
      timeText = "${TimeHelper.DayTimeToString(task.taskStartTime)}-${TimeHelper.DayTimeToString(task.taskEndTime)}",
      description = task.description;

  @override
  State<TaskWidget> createState() => _TaskWidgetState();
}

class _TaskWidgetState extends State<TaskWidget> {
  //STYLE
  final EdgeInsetsGeometry outerPadding = EdgeInsets.only(top: 10);

  final EdgeInsetsGeometry innerBlockPadding = EdgeInsets.only(
    left: 10,
    right: 10,
    top: 15,
    bottom: 15,
  );

  @override
  void initState() {
    super.initState();
    widget.updateState = updateState;
  }

  void updateState() async{
    widget.task = await TaskModel().getTask(widget.task.id);
    setState(() {
      widget.timeText = "${TimeHelper.DayTimeToString(widget.task.taskStartTime)}-${TimeHelper.DayTimeToString(widget.task.taskEndTime)}";
      widget.description = widget.task.description;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Slidable(
      startActionPane: _slideableDeleteButton(),
      endActionPane: _slideableEditButton(),
      child: _taskContent(),
    );
  }

  void _deleteTask() {
    widget._onDeleteCallback.call(widget.task.id);
  }

  //WIDGETS

  Widget _taskContent() {
    return Material(
      color: Colors.black12,
      child: Padding(
        padding: innerBlockPadding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [_taskTime(), _taskDescription(), _taskWastedTime()],
        ),
      ),
    );
  }

  ActionPane _slideableEditButton() {
    return ActionPane(
      motion: ScrollMotion(),
      children: [
        SlidableAction(
          onPressed: (context) {
            widget.taskBlock.showEditFormDialog(context, widget.task);
          },
          backgroundColor: Colors.blue,
          icon: Icons.edit,
          label: 'Edit',
        ),
      ],
    );
  }

  ActionPane _slideableDeleteButton() {
    return ActionPane(
      motion: DrawerMotion(),
      children: [
        SlidableAction(
          flex: 1,
          backgroundColor: Colors.red,
          onPressed: (context) {
            _deleteTask();
          },
          icon: Icons.delete,
          label: 'Delete',
        ),
      ],
    );
  }

  Widget _taskTime() {
    return SizedBox(width: 90, child: Text(widget.timeText));
  }

  Widget _taskWastedTime() {
    return SizedBox(
      width: 50,
      child: Text(TimeHelper.DurationToString(widget.task.duration)),
    );
  }

  Widget _taskDescription() => Expanded(flex: 2, child: Text(widget.description));

}