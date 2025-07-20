import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:flutter/material.dart';

class TaskContainer extends InheritedWidget {
  final TaskController taskController;

  TaskContainer({super.key, required super.child}) : taskController = TaskController();

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    // TODO: implement updateShouldNotify
    // throw UnimplementedError();
    return true;
  }

  static TaskContainer? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<TaskContainer>();
  }

  static TaskContainer of(BuildContext context) {
    final TaskContainer? result = maybeOf(context);
    assert(result != null, 'No TaskContainer found in context');
    return result!;
  }
}