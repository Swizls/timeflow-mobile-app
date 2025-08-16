import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Services/FileServices/JsonFileService.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';

abstract class TaskHelper{
  static double calculateDayHours(List<TaskData> tasks){
    if(tasks.isEmpty)
      return 0;

    DateTime startHour = tasks
        .map((task) => task.taskStartTime)
        .reduce((a, b) => a.isBefore(b) ? a : b);

    DateTime lastHour = tasks
        .map((task) => task.taskEndTime)
        .reduce((a, b) => b.isAfter(a) ? b : a);

    return lastHour.difference(startHour).inMinutes / 60;
  }

  static double calculateMultipleDays(List<TaskData> tasks){
    double totalHours = 0;

    if(tasks.isEmpty)
      return totalHours;

    final Map<DateTime, List<TaskData>> groupedTasks = {};

    tasks.sort((a, b) => a.taskStartTime.millisecondsSinceEpoch.compareTo(b.taskStartTime.millisecondsSinceEpoch));

    DateTime currentDayToCalculate = tasks.first.taskStartTime;

    for(TaskData task in tasks){
      if(task.taskStartTime.day != currentDayToCalculate.day)
        currentDayToCalculate = task.taskStartTime;

      groupedTasks.putIfAbsent(currentDayToCalculate, () => []).add(task);
    }

    for(DateTime date in groupedTasks.keys){
      totalHours += calculateDayHours(groupedTasks[date]!);
    }

    return totalHours;
  }

  static Future<double> calculateSalary(double hours) async => hours * await ServiceLocator.get<JsonFileService>().read<double>('salary_rate');
}