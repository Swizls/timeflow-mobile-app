import 'package:date_field/date_field.dart';
import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart';

import '../../../DataModels/TaskDataModel.dart';
import '../../Forms/TaskEditForm.dart';

class Task extends StatelessWidget {
  final TaskData task;
  final String timeText;
  final String description;
  final Duration duration;
  final ValueChanged<int> onDeleteCallback;

  //STYLE
  final EdgeInsetsGeometry outerPadding = EdgeInsets.only(top: 10);
  final EdgeInsetsGeometry innerBlockPadding = EdgeInsets.only(
    left: 10,
    right: 10,
    top: 15,
    bottom: 15,
  );

  Task({super.key, required TaskData task, required ValueChanged<int> onDelete})
    : task = task,
      timeText =
          "${TimeHelper.DayTimeToString(task.taskStartTime)}-${TimeHelper.DayTimeToString(task.taskEndTime)}",
      description = task.description,
      duration = task.duration,
      onDeleteCallback = onDelete;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      startActionPane: _slidableDeleteButton(),
      endActionPane: _slidableEditButton(),
      child: _taskContent(),
    );
  }

  Container _taskContent() {
    return Container(
      child: Material(
        color: Colors.black12,
        child: Padding(
          padding: innerBlockPadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [_taskTime(), _taskDescription(), _taskWastedTime()],
          ),
        ),
      ),
    );
  }

  ActionPane _slidableEditButton() {
    return ActionPane(
      motion: ScrollMotion(),
      children: [
        SlidableAction(
          onPressed: (context) {
            showDialog(
              context: context,
              builder: (context) {
                return TaskEditForm(task: task);
              },
            );
          },
          backgroundColor: Colors.blue,
          icon: Icons.edit,
          label: 'Edit',
        ),
      ],
    );
  }

  ActionPane _slidableDeleteButton() {
    return ActionPane(
      motion: DrawerMotion(),
      children: [
        SlidableAction(
          flex: 1,
          backgroundColor: Colors.red,
          onPressed: (context) {
            deleteTask();
          },
          icon: Icons.delete,
          label: 'Delete',
        ),
      ],
    );
  }

  Widget _taskTime() {
    return SizedBox(width: 90, child: Text(timeText));
  }

  Widget _taskWastedTime() {
    return SizedBox(
      width: 50,
      child: Text("${TimeHelper.DurationToString(task.duration)}"),
    );
  }

  Widget _taskDescription() => Expanded(flex: 2, child: Text(description));

  void deleteTask() {
    onDeleteCallback.call(task.id);
  }
}


