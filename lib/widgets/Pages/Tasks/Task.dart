import 'package:flutter/material.dart';

import '../../../DataModels/TaskDataModel.dart';

class Task extends StatelessWidget{
  final EdgeInsetsGeometry outerPadding = EdgeInsets.only(bottom: 10);
  final EdgeInsetsGeometry innerBlockPadding = EdgeInsets.only(left: 10, right: 10, top: 15, bottom: 15);
  final String timeText;
  final String description;
  final Duration duration;

  Task({super.key, required TaskDataModel task}) :
        timeText = "${task.taskStartTime.hour.toString().padLeft(2, '0')}:${task.taskStartTime.minute.toString().padLeft(2, '0')}-${task.taskEndTime.hour.toString().padLeft(2, '0')}:${task.taskEndTime.minute.toString().padLeft(2, '0')}",
        description = task.description,
        duration = task.duration;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: outerPadding,
        child: Material(
          color: Colors.black12,
          child: Padding(
            padding: innerBlockPadding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                    width: 90,
                    child: Text(timeText)),
                Expanded(flex: 2, child: Text(description)),
                SizedBox(
                    width: 50,
                    child: Text("${duration.inHours.toString().padLeft(2, '0')}:${(duration.inMinutes % 60).toString().padLeft(2, '0')}")),
              ],
            )
          )
        ),
      ),
    );
  }
}