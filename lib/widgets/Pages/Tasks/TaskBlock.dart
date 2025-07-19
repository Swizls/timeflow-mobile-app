import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatefulWidget{
  static const int SALARY_RATE = 8;

  final TaskController taskController;

  List<TaskData> tasks;
  String taskBlockDate = "26.06.25";

  TaskBlock({super.key, required List<TaskData> tasks, required TaskController taskController}) :
        tasks = tasks,
        taskBlockDate = TimeHelper.DateToString(tasks[0].taskStartTime),
        taskController = taskController;

  @override
  State<TaskBlock> createState() => _TaskBlockState();
}

class _TaskBlockState extends State<TaskBlock> {
  final TextStyle style = TextStyle(fontSize: 24);

  double dayCountedHours = 0;

  @override
  Widget build(BuildContext context) {
    dayCountedHours = _countDayHours();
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
          children: _blockContent(),
        ),
      ),
    );
  }

  List<Widget> _blockContent() {
    return [
          _blockHeader(),
          for(final TaskData task in widget.tasks)
            Column(children: [
              SizedBox(height: 10,),
              Task(task: task, onDelete: deleteTask),
            ]),
        ];
  }

  Widget _blockHeader() {
    return Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.taskBlockDate, style: style,),
                TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Color(0xFF3A3A3A)),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                    padding: WidgetStateProperty.all(EdgeInsets.all(10)),
                    shape: WidgetStateProperty.all(CircleBorder())
                  ),
                  onPressed: () {},
                  child: Icon(Icons.add)
                ),
                Row(
                  children: [
                    Text("${dayCountedHours.toStringAsFixed(1)}hr"),
                    SizedBox(width: 10),
                    Text("(${(TaskBlock.SALARY_RATE * dayCountedHours).toStringAsFixed(2)} \u{20AC})")
                  ],
                ),
              ],
            ),
          ]
        )
    );
  }

  double _countDayHours(){
    double hours = 0;
    for(var task in widget.tasks)
      hours += task.taskEndTime.difference(task.taskStartTime).inMinutes / 60;

    return hours;
  }

  void deleteTask(int taskID) {
    widget.taskController.deleteTask(taskID);

    widget.tasks.removeWhere((element) => element.id == taskID);

    setState(() {});
  }
}