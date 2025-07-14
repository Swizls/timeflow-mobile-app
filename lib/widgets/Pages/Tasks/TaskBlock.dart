import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatelessWidget{
  static const int SALARY_RATE = 8;

  final List<TaskDataModel> _tasks;
  final TextStyle style = TextStyle(fontSize: 24);
  String taskBlockDate = "26.06.25";
  double dayCountedHours = 0;

  TaskBlock({super.key, required List<TaskDataModel> tasks}) :
        _tasks = tasks,
        taskBlockDate = tasks[0].taskStartTime.day.toString().padLeft(2, "0") + "." + tasks[0].taskStartTime.month.toString().padLeft(2, "0") + "." + tasks[0].taskStartTime.year.toString().padRight(2, "0");

  double countDayHours(){
    double hours = 0;
    for(var task in _tasks)
      hours += task.taskEndTime.difference(task.taskStartTime).inMinutes / 60;

    return hours;
  }

  @override
  Widget build(BuildContext context) {
    dayCountedHours = countDayHours();
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Material(
        color: Colors.white10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.0),
        ),
        elevation: 12.0,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //HEADER
            Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(taskBlockDate, style: style,),
                    Row(
                      children: [
                        Text("${dayCountedHours.toStringAsFixed(1)}hr"),
                        SizedBox(width: 10),
                        Text("(${(SALARY_RATE * dayCountedHours).toStringAsFixed(2)} \u{20AC})")
                      ],
                    )
                  ],
                )
            ),
            //BODY
            for(final TaskDataModel task in _tasks)
              Task(task: task),
          ],
        ),
      ),
    );
  }
}