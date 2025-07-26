import 'package:fabro_timer/widgets/Pages/Statistics/StatisticPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../DataModels/TaskDataModel.dart';

class StatisticElement extends StatefulWidget{
  final TimePeriod timePeriod;
  final List<TaskData> tasks;
  final String text;
  final IconData icon;

  const StatisticElement({super.key, required this.timePeriod, required this.tasks, required this.text, required this.icon});

  @override
  State<StatisticElement> createState() => _StatisticElementState();
}

class _StatisticElementState extends State<StatisticElement> {
  static const double ICON_SIZE = 50;
  final TextStyle numbersStyle = TextStyle(fontSize: 50);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(widget.icon, size: ICON_SIZE,),
        Text(widget.text, style: numbersStyle,),
      ],
    );
  }
}