import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:flutter/material.dart';

import '../../../DataModels/TaskDataModel.dart';

class Task extends StatelessWidget{
  final TaskData task;
  final String timeText;
  final String description;
  final Duration duration;
  final ValueChanged<int> onDeleteCallback;

  Task({super.key, required TaskData task, required ValueChanged<int> onDelete}) :
        task = task,
        timeText = "${TimeHelper.DayTimeToString(task.taskStartTime)}-${TimeHelper.DayTimeToString(task.taskEndTime)}",
        description = task.description,
        duration = task.duration,
        onDeleteCallback = onDelete;


  final EdgeInsetsGeometry outerPadding = EdgeInsets.only(bottom: 10);

  final EdgeInsetsGeometry innerBlockPadding = EdgeInsets.only(left: 10, right: 10, top: 15, bottom: 15);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: deleteTask,
      child: Container(
        child: Padding(
          padding: outerPadding,
          child: Material(
            color: Colors.black12,
            child: Padding(
              padding: innerBlockPadding,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _taskTime(),
                  _taskDescription(),
                  _taskWastedTime(),
                ],
              )
            )
          ),
        ),
      ),
    );
  }

  Widget _taskTime() {
    return SizedBox(
        width: 90,
        child: Text(timeText)
    );
  }

  Widget _taskWastedTime() {
    return SizedBox(
                  width: 50,
                  child: Text("${TimeHelper.DurationToString(task.duration)}")
    );
  }

  Widget _taskDescription() => Expanded(flex: 2, child: Text(description));

  void deleteTask() {
    onDeleteCallback.call(task.id);
  }
}