import 'dart:async';
import 'dart:ffi';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/SharedPreferencesService.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef TimerUpdateCallback = void Function(int seconds, int minutes, int hours);

class TimerController {
  TimerController({required this.taskTextField}) :
        _model = TaskModel(),
        _countTimeStart = DateTime.now();

  static const String START_TIME_KEY = "countTimeStart";

  final TaskModel _model;

  final TextEditingController taskTextField;
  late SharedPreferencesService prefService;

  DateTime? _countTimeStart;
  bool _isTimerStarted = false;

  TimerUpdateCallback? _onUpdate;

  VoidCallback? onTimerStart;
  VoidCallback? onTimerEnd;

  Duration get difference => DateTime.now().difference(_countTimeStart!);

  bool get isTimerStarted => _isTimerStarted;

  Future<void> initializeTimer() async{
    prefService = SharedPreferencesService();
    prefService.init();

    _countTimeStart = _getCountdownTimeFromPrefs();

    if(_countTimeStart != null) {
      resumeTimer();
    }
  }

  void resumeTimer(){
    _isTimerStarted = true;
    onTimerStart?.call();
    _updateTimer();
  }

  void startTimer(){
    _isTimerStarted = true;
    _countTimeStart = DateTime.now();
    _updateTimer();
    onTimerStart?.call();

    _setCountdownTimeStartInPrefs(_countTimeStart);
  }

  void stopTimer() {
    TaskData data = TaskData(
        description: taskTextField.text,
        taskStartTime: _countTimeStart!,
        taskEndTime: DateTime.now()
    );
    _model.saveTask(data);

    _onUpdate?.call(0, 0, 0);
    taskTextField.clear();

    _isTimerStarted = false;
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
      prefService.setValueByKey<int>(START_TIME_KEY, countTimeStart.millisecondsSinceEpoch);
  }

  DateTime? _getCountdownTimeFromPrefs() {
    if (prefService.isKeyExists(START_TIME_KEY)) {
      var savedTime = prefService.getValueByKey<int>(START_TIME_KEY);
      return DateTime.fromMillisecondsSinceEpoch(savedTime!);
    }
    return null;
  }
}