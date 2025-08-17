import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TimerWidget extends StatefulWidget{
  final TimerController controller;

  const TimerWidget({super.key, required this.controller});

  @override
  State createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget>{
  final TextStyle timerTextStyle = TextStyle(fontSize: 60);

  String startAtText = '';

  int _seconds = 0;
  int _minutes = 0;
  int _hours = 0;

  Widget get _timerText => Text('${_hours.toString().padLeft(2, '0')}:${_minutes.toString().padLeft(2, '0')}:${_seconds.toString().padLeft(2, '0')}', style: timerTextStyle);

  @override
  void initState() {
    super.initState();
    widget.controller.onTimerStart = onTimerStart;
    widget.controller.onTimerEnd = onTimeEnd;
    widget.controller.setUpdateCallback(updateTimerText);
  }

  void onTimerStart(){
    startAtText = 'Started at: ${TimeHelper.dayTimeToString(widget.controller.countTimeStart!)}';
  }

  void onTimeEnd(){
    startAtText = '';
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
    if(widget.controller.isTimerStarted){
      startAtText = 'Started at: ${TimeHelper.dayTimeToString(widget.controller.countTimeStart!)}';
      _seconds = widget.controller.difference.inSeconds % 60;
      _minutes = widget.controller.difference.inMinutes % 60;
      _hours = widget.controller.difference.inHours;
    }
    else{
      startAtText = '';
    }

    return SizedBox(
      height: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(startAtText),
          SizedBox(height: 1,),
          _timerText,
        ],
      ),
    );
  }
}