import 'dart:async';
import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Services/FileServices/SharedPreferencesService.dart';
import 'package:flutter/cupertino.dart';

typedef TimerUpdateCallback = void Function(int seconds, int minutes, int hours);

class TimerController {
  TimerController({required this.prefService, required TaskController taskController, required this.taskTextField}) : _taskController = taskController,
        countTimeStart = DateTime.now();

  static const String START_TIME_KEY = "countTimeStart";

  final TaskController _taskController;

  final TextEditingController taskTextField;
  late SharedPreferencesService prefService;

  DateTime? countTimeStart;

  TimerUpdateCallback? _onUpdate;

  VoidCallback? onTimerStart;
  VoidCallback? onTimerEnd;

  Duration get difference => DateTime.now().difference(countTimeStart!);

  bool get isTimerStarted => countTimeStart != null;

  Future<void> initializeTimer() async{
    countTimeStart = await _getCountdownTimeFromPrefs();

    if(countTimeStart != null) {
      resumeTimer();
    }
  }

  void resumeTimer(){
    onTimerStart?.call();
    _updateTimer();
  }

  void startTimer(){
    countTimeStart = DateTime.now();
    _updateTimer();
    onTimerStart?.call();

    _setCountdownTimeStartInPrefs(countTimeStart);
  }

  void stopTimer() {
    TaskData data = TaskData(
        description: taskTextField.text,
        taskStartTime: countTimeStart!,
        taskEndTime: DateTime.now(),
        isSynced: false,
    );

    _taskController.addTask(data);

    _onUpdate?.call(0, 0, 0);
    countTimeStart = null;
    taskTextField.clear();

    onTimerEnd?.call();

    _setCountdownTimeStartInPrefs(null);
  }

  void setUpdateCallback(TimerUpdateCallback callback) => _onUpdate = callback;

  void onTimerButtonPress() {
    if (isTimerStarted) {
      stopTimer();
    } else {
      startTimer();
    }
  }

  void _updateTimer(){
    if(!isTimerStarted) {
      return;
    }

    _onUpdate?.call(difference.inSeconds % 60, difference.inMinutes % 60, difference.inHours);

    Timer(Duration(seconds: 1), _updateTimer);
  }

  Future<void> _setCountdownTimeStartInPrefs(DateTime? countTimeStart) async{
    if(countTimeStart == null)
      prefService.removeKey(START_TIME_KEY);
    else
      prefService.write<int>(countTimeStart.millisecondsSinceEpoch, key: START_TIME_KEY);
  }

  Future<DateTime?> _getCountdownTimeFromPrefs() async{
    if (prefService.isKeyExists(START_TIME_KEY)) {
      var savedTime = await prefService.read<int>(key: START_TIME_KEY);

      return savedTime == null ? null : DateTime.fromMillisecondsSinceEpoch(savedTime);
    }
    return null;
  }
}