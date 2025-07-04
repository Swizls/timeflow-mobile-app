class TimerController {
  bool _isTimerStarted = false;

  bool get isTimerStarted => _isTimerStarted;

  void startCountTime(){
    print("Timer started");
    _isTimerStarted = true;
  }

  void endCountTime(){
    print("Timer stopped");
    _isTimerStarted = false;
  }
}