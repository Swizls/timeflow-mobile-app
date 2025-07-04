import 'dart:async';

import 'package:fabro_timer/widgets/TimerWidget.dart';

typedef TimerUpdateCallback = void Function(int seconds, int minutes, int hours);

class TimerController {
  TimerUpdateCallback? _onUpdate;

  bool _isTimerStarted = false;
  int _passedTimeInSeconds = 0;

  bool get isTimerStarted => _isTimerStarted;

  void startTimer(){
    _isTimerStarted = true;
    _updateTimer();
  }

  void stopTimer() {
    _passedTimeInSeconds = 0;
    _isTimerStarted = false;
  }

  void setUpdateCallback(TimerUpdateCallback callback) => _onUpdate = callback;

  void _updateTimer(){
    if(!isTimerStarted) return;
    _passedTimeInSeconds++;

    _onUpdate?.call(
      _passedTimeInSeconds % 60,
      (_passedTimeInSeconds ~/ 60) % 60,
      _passedTimeInSeconds ~/ 3600,
    );

    var timer = Timer(Duration(seconds: 1), _updateTimer);
  }
}