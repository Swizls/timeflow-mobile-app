import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text("26.06.25"),
          Task(),
          Task(),
          Task(),
        ],
      ),
    );
  }
}