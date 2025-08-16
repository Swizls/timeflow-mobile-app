import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:flutter/material.dart';
import '../../../Services/FileServices/SharedPreferencesService.dart';
import '../../../Services/ServiceLocator.dart';
import '../../../Services/SynchronizationService.dart';
import 'TaskInput.dart';
import 'TimerWidget.dart';

class TimerPage extends StatelessWidget {
  const TimerPage({super.key});

  @override
  Widget build(BuildContext context) {
    var textEditingController = TextEditingController();

    var controller = TimerController(
        prefService: ServiceLocator.get<SharedPreferencesService>(),
        taskController: TaskController(TaskModel(), ServiceLocator.get<SynchronizationService>()),
        taskTextField: textEditingController
    );
    controller.initializeTimer();

    var taskInputWidget = TaskInput(textEditingController: textEditingController, timerController: controller, onPressCallback: controller.onTimerButtonPress);
    var timerWidget = TimerWidget(controller: controller);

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
