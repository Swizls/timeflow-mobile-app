import 'dart:async';
import 'package:fabro_timer/Models/TimerModel.dart';
import 'package:flutter/cupertino.dart';

typedef TimerUpdateCallback = void Function(int seconds, int minutes, int hours);

class TimerController {
  TimerUpdateCallback? _onUpdate;

  final TimerModel _model;
  final TextEditingController _taskTextField;

  DateTime _countTimeStart;

  Duration get difference => DateTime.now().difference(_countTimeStart);

  TimerController({required TextEditingController taskInput}) :
        _model = TimerModel(),
        _taskTextField = taskInput,
        _countTimeStart = DateTime.now();

  bool _isTimerStarted = false;

  bool get isTimerStarted => _isTimerStarted;

  void startTimer(){
    _isTimerStarted = true;
    _countTimeStart = DateTime.now();
    _updateTimer();
  }

  void stopTimer() {
    _model.saveTime(_taskTextField.text, _countTimeStart, DateTime.now());

    _onUpdate?.call(0, 0, 0);
    _taskTextField.clear();

    _isTimerStarted = false;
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
    if(!isTimerStarted) return;

    _onUpdate?.call(difference.inSeconds % 60, difference.inMinutes % 60, difference.inHours);

    Timer(Duration(seconds: 1), _updateTimer);
  }
}