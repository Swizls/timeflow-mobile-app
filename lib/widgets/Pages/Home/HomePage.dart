import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/widgets/TaskInput.dart';
import 'package:fabro_timer/widgets/TimerWidget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    var controller = TimerController();
    var timerWidget = TimerWidget(controller: controller,);
    var taskInputWidget = TaskInput(controller: controller);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(title),
      ),
      body: Container(
          alignment: Alignment.center,
          child: SizedBox(
              height: double.infinity,
              child:  Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(flex: 3, child: timerWidget,),
                  Expanded(flex: 1, child: taskInputWidget,)
                ],)
          )
      ),
    );
  }
}