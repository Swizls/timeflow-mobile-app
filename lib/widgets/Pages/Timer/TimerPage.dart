import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:flutter/material.dart';
import '../../../Services/FileServices/SharedPreferencesService.dart';
import '../../../Services/ServiceLocator.dart';
import 'TaskInput.dart';
import 'TimerWidget.dart';

class TimerPage extends StatelessWidget {
  const TimerPage({super.key, required this.timerController,});

  final TimerController timerController;

  @override
  Widget build(BuildContext context) {
    var taskInputWidget = TaskInput(textEditingController: timerController.taskTextField, timerController: timerController, onPressCallback: timerController.onTimerButtonPress);
    var timerWidget = TimerWidget(controller: timerController);

    return Container(
        alignment: Alignment.center,
        child: SizedBox(
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(flex: 3, child: timerWidget),
              taskInputWidget,
            ],
          ),
        ),
    );
  }
}
