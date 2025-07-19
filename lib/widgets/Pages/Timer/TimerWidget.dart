import 'dart:async';

import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TimerWidget extends StatefulWidget{
  final TimerController controller;

  const TimerWidget({super.key, required TimerController controller}) : controller = controller;

  @override
  State createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget>{
  final TextStyle style = TextStyle(fontSize: 60);

  int _seconds = 0;
  int _minutes = 0;
  int _hours = 0;

  Widget get _timerText => Text('${_hours.toString().padLeft(2, '0')}:${_minutes.toString().padLeft(2, '0')}:${_seconds.toString().padLeft(2, '0')}', style: style);

  @override
  void initState() {
    super.initState();
    widget.controller.setUpdateCallback(updateTimerText);
  }

  void updateTimerText(int seconds, int minutes, int hours){
    if(!mounted)
      return;

    _seconds = seconds;
    _minutes = minutes;
    _hours = hours;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _timerText
    );
  }
}