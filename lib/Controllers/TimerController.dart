import 'dart:async';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef TimerUpdateCallback = void Function(int seconds, int minutes, int hours);

class TimerController {
  static const String START_TIME_KEY = "countTimeStart";

  TimerUpdateCallback? _onUpdate;

  final TaskModel _model;
  final TextEditingController _taskTextField;

  DateTime? _countTimeStart;

  Duration get difference => DateTime.now().difference(_countTimeStart!);

  TimerController({required TextEditingController taskInput}) :
        _model = TaskModel(),
        _taskTextField = taskInput,
        _countTimeStart = DateTime.now();

  bool _isTimerStarted = false;

  bool get isTimerStarted => _isTimerStarted;

  Future<void> initializeTimer() async{
    _countTimeStart = await _getCountdownTimeFromPrefs();

    if(_countTimeStart != null) {
      resumeTimer();
    }
  }

  void resumeTimer(){
    _isTimerStarted = true;
    _updateTimer();
  }

  void startTimer(){
    _isTimerStarted = true;
    _countTimeStart = DateTime.now();
    _updateTimer();

    _setCountdownTimeStartInPrefs(_countTimeStart);
  }

  void stopTimer() {
    _model.saveTime(_taskTextField.text, _countTimeStart!, DateTime.now());

    _onUpdate?.call(0, 0, 0);
    _taskTextField.clear();

    _isTimerStarted = false;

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
    final prefs = await SharedPreferences.getInstance();

    if(countTimeStart == null){
      prefs.remove(START_TIME_KEY);
    }
    else{
      prefs.setInt(START_TIME_KEY, countTimeStart.millisecondsSinceEpoch);
    }
  }

  Future<DateTime?> _getCountdownTimeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final bool isKeyExist = await prefs.containsKey(START_TIME_KEY);

    if (isKeyExist) {
      var savedTime = await prefs.getInt(START_TIME_KEY);
      return DateTime.fromMillisecondsSinceEpoch(savedTime!);
    }
    return null;
  }
}