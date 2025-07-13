import 'package:flutter/material.dart';

import '../../../DataModels/TaskDataModel.dart';

class Task extends StatelessWidget{
  final EdgeInsetsGeometry outerPadding = EdgeInsets.all(10);
  final EdgeInsetsGeometry innerBlockPadding = EdgeInsets.all(20);
  final String timeText;
  final String description;

  Task({super.key, required TaskDataModel task}) :
        timeText = "${task.taskStartTime.hour.toString().padLeft(2, '0')}:${task.taskStartTime.minute.toString().padLeft(2, '0')}-${task.taskEndTime.hour.toString().padLeft(2, '0')}:${task.taskEndTime.minute.toString().padLeft(2, '0')}",
        description = task.description;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: outerPadding,
        child: Material(
          color: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22.0),
          ),
          elevation: 12.0,
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: innerBlockPadding,
            child: Row(
              children: [
                Text(timeText),
                SizedBox(width: 50,),
                Text(description)
              ],
            )
          )
        ),
      ),
    );
  }
}