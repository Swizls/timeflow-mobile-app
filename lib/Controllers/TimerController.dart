import 'dart:async';

import 'package:fabro_timer/Models/TimerModel.dart';
import 'package:fabro_timer/widgets/TaskInput.dart';

typedef TimerUpdateCallback = void Function(int seconds, int minutes, int hours);

class TimerController {
  TimerUpdateCallback? _onUpdate;

  final TimerModel _model;

  TimerController() : _model = TimerModel();

  bool _isTimerStarted = false;
  int _passedTimeInSeconds = 0;

  int get _seconds => _passedTimeInSeconds % 60;
  int get _minutes => (_passedTimeInSeconds ~/ 60) % 60;
  int get _hours => _passedTimeInSeconds ~/ 3600;

  bool get isTimerStarted => _isTimerStarted;

  void startTimer(){
    _isTimerStarted = true;
    _updateTimer();
  }

  void stopTimer() {
    _model.saveTime(_seconds, _minutes, _hours);
    _passedTimeInSeconds = 0;
    _isTimerStarted = false;
  }

  void setUpdateCallback(TimerUpdateCallback callback) => _onUpdate = callback;

  void _updateTimer(){
    if(!isTimerStarted) return;
    _passedTimeInSeconds++;

    _onUpdate?.call(_seconds, _minutes, _hours,);

    var timer = Timer(Duration(seconds: 1), _updateTimer);
  }
}