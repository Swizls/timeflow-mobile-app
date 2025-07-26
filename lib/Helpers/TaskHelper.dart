import 'package:fabro_timer/DataModels/TaskDataModel.dart';

class TaskHelper{
  static const double SALARY_RATE_PER_HOUR = 8;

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

  static double calculateWeekHours(List<TaskData> tasks){
    double totalHours = 0;

    final Map<DateTime, List<TaskData>> groupedTasks = {};

    DateTime date = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

    for(TaskData task in tasks)
      groupedTasks.putIfAbsent(date, () => []).add(task);

    for(DateTime date in groupedTasks.keys){
      totalHours += calculateDayHours(groupedTasks[date]!);
    }

    return totalHours;
  }

  static double calculateMonthHours(List<TaskData> tasks){
    return 0;
  }

  static double calculateYearHours(List<TaskData> tasks){
    return 0;
  }

  static double calculateSalary(double hours) => hours * SALARY_RATE_PER_HOUR;
}