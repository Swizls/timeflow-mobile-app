import 'dart:convert';

import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/FileServices/IFileService.dart';
import 'package:fabro_timer/Services/SynchronizationService.dart';
import 'package:fabro_timer/widgets/Forms/FormInteractionStrategies/AddTaskStrategy.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../DataModels/TaskDataModel.dart';
import '../widgets/Forms/FormInteractionStrategies/EditTaskStrategy.dart';
import '../widgets/Forms/TaskForm.dart';
import '../widgets/Pages/Tasks/Task.dart';

class TaskController{
  TaskController(this._model, this._syncService, this._fileService);

  static const String DELETED_TASKS_FILENAME = 'deletedTasksIds';
  static const String DELETED_TASKS_KEY = 'deleted_task_ids';

  final TaskModel _model;
  final SynchronizationService _syncService;
  final IFileService _fileService;

  List<VoidCallback> onTaskAdd = [];
  List<ValueChanged<int>> onDeleteListeners = [];
  List<ValueChanged<int>> onEditListeners = [];
  List<TaskWidget> taskWidgets = [];

  Future<void> addTask(TaskData data) async{
    if(await _model.saveTask(data) == false)
      return;

    await _syncService.sync();

    for (var element in onTaskAdd) {
      element.call();
    }
  }

  Future<TaskData> getTask(int id) async {
    return await _model.getTask(id);
  }

  Future<List<TaskData>> getTasks() async {
    return await _model.getTasks();
  }

  Future<List<TaskData>> getTasksByDate(DateTime date) async {
    List<TaskData> tasks = await _model.getTasks();

    return tasks.where((element) =>
        element.taskStartTime.day == date.day
        && element.taskStartTime.month == date.month
        && element.taskStartTime.year == date.year).toList();
  }

  Future<void> deleteTask(int id) async {
    TaskData task = await _model.getTask(id);
    String taskUuid = task.uuid ?? "";

    taskWidgets.removeWhere((element) => element.task.id == id);
    for (var callback in onDeleteListeners) {
      callback.call(id);
    }

    var deletedTaskIds = await _fileService.read<List<dynamic>>(filename: DELETED_TASKS_FILENAME, key: DELETED_TASKS_KEY) ?? [];

    if(!deletedTaskIds.contains(taskUuid))
      deletedTaskIds.add(taskUuid);

    await _fileService.write<List<dynamic>>(deletedTaskIds, filename: DELETED_TASKS_FILENAME, key: DELETED_TASKS_KEY);

    await _model.deleteTask(id);

    await _syncService.sync();
  }

  void editTask(TaskData editedTask) async{
    editedTask.isSynced = false;

    await _model.editTask(editedTask);

    if(await _syncService.sync() == false)
      return;

    for (var callback in onEditListeners) {
      callback.call(editedTask.id!);
    }
  }

  void showTaskEditDialog(BuildContext context, TaskData task){
    showDialog(context: context, builder: (context) {
      return TaskForm(taskData: task, taskController: this, strategy: EditTaskStrategy(task, this));
    });
  }

  void showTaskAddDialog(BuildContext context, DateTime startDate){
    var task = TaskData.empty();

    task.taskStartTime = startDate;
    task.taskEndTime = startDate;

    showDialog(context: context, builder: (context) {
      return TaskForm(taskData: task, taskController: this, strategy: AddTaskStrategy(task, this));
    });
  }

  Future<List<TaskData>> getTasksInTimePeriod(DateTime startDate, DateTime endDate) async {
    List<TaskData> tasksInPeriod = [];
    DateTime currentDate = endDate;

    while(currentDate.isAfter(startDate)){
      tasksInPeriod.addAll(await getTasksByDate(currentDate));
      currentDate = currentDate.subtract(Duration(days: 1));
    }

    return tasksInPeriod;
  }
}