import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/widgets/Pages/Home/TaskInput.dart';
import 'package:flutter/material.dart';


class TimerButton extends StatefulWidget{
  final TimerController controller;
  final TaskInput taskInput;

  const TimerButton({super.key, required this.controller, required this.taskInput});

  @override
  State createState() => _TimerButtonState();
}

class _TimerButtonState extends State<TimerButton>{
  final Icon playIcon = Icon(Icons.play_arrow);
  final Icon pauseIcon = Icon(Icons.pause);

  late Icon _buttonIcon;

  @override
  void initState(){
   super.initState();
   _buttonIcon = playIcon;
  }

  void onButtonPress(){
    if(widget.controller.isTimerStarted) {
      widget.controller.stopTimer();
      _buttonIcon = Icon(Icons.play_arrow);
    }
    else {
      if(widget.taskInput.isTextFieldEmpty) return;

      widget.controller.startTimer();
      _buttonIcon = Icon(Icons.pause);
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.deepPurpleAccent,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: _buttonIcon,
        onPressed: onButtonPress,
        iconSize: 28,
      ),
    );
  }
}