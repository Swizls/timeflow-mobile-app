import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Forms/TaskEditForm.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatefulWidget{
  static const int SALARY_RATE = 8;

  List<TaskData> tasks;

  final TaskController taskController;

  String get taskBlockDate => TimeHelper.DateToString(tasks[0].taskStartTime);

  TaskBlock({super.key, required this.tasks, required this.taskController}) {
    List<TaskWidget> taskWidgets = [];

    for(var task in tasks) {
      var widget = TaskWidget(task: task, taskBlock: this, onDelete: taskController.deleteTask);
      taskWidgets.add(widget);
    }
    taskController.taskWidgets = taskWidgets;
  }

  @override
  State<TaskBlock> createState() => _TaskBlockState();
  
  void showEditFormDialog(BuildContext context,TaskData task){
    showDialog(context: context, builder: (context) {
      return TaskEditForm(taskData: task, taskBlock: this, taskController: taskController,);
    });
  }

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

  //WIDGETS

  List<Widget> _blockContent() {
    return [
          _blockHeader(),
          for(final TaskWidget taskWidget in widget.taskController.taskWidgets)
            Column(children: [
              SizedBox(height: 10,),
              taskWidget,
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
                IconButton(
                  icon: Icon(Icons.add),
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Color(0xFF3A3A3A)),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                    padding: WidgetStateProperty.all(EdgeInsets.all(10)),
                    shape: WidgetStateProperty.all(CircleBorder())
                  ),
                  onPressed: () {},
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
}