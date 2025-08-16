import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Helpers/TaskHelper.dart';
import 'package:fabro_timer/Helpers/TimeHelper.dart';
import 'package:fabro_timer/Services/FileServices/JsonFileService.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:flutter/material.dart';

class TaskBlock extends StatefulWidget {
  static const int WORK_START_HOUR = 8;

  final List<TaskData> tasks;
  final TaskController taskController;
  final DateTime taskBlockDate;

  TaskBlock({super.key, required this.tasks, required this.taskController})
    : taskBlockDate = DateTime(tasks[0].taskStartTime.year, tasks[0].taskStartTime.month, tasks[0].taskStartTime.day, WORK_START_HOUR);

  @override
  State<TaskBlock> createState() => _TaskBlockState();
}

class _TaskBlockState extends State<TaskBlock> with AutomaticKeepAliveClientMixin {
  final TextStyle style = TextStyle(fontSize: 24);

  double dayCountedHours = 0;

  @override
  void initState() {
    super.initState();

    widget.taskController.onDeleteListeners.add(_onTaskDelete);
    widget.taskController.onTaskAdd.add(_onTaskAdd);
    widget.taskController.onEditListeners.add(_onTaskEdit);
  }

  @override
  void dispose() {
    super.dispose();
    widget.taskController.onDeleteListeners.remove(_onTaskDelete);
    widget.taskController.onTaskAdd.remove(_onTaskAdd);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    dayCountedHours = TaskHelper.calculateDayHours(widget.tasks);
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Material(
        color: Colors.white10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.0),
        ),
        elevation: 12.0,
        clipBehavior: Clip.antiAlias,
        child: _blockContent(),
      ),
    );
  }

  void _deleteTask(int taskID) => widget.taskController.deleteTask(taskID);

  void _addTask() => widget.taskController.showTaskAddDialog(context, widget.taskBlockDate);

  @override
  bool get wantKeepAlive => true;

  //CALLBACKS

  void _onTaskAdd() async {
    var tasks = await widget.taskController.getTasksByDate(widget.taskBlockDate);

    var newTasks = tasks.where((task) => !widget.tasks.any((t) => t.id == task.id)).toList();

    widget.tasks.addAll(newTasks);

    setState(() {
      dayCountedHours = TaskHelper.calculateDayHours(widget.tasks);
    });
  }

  void _onTaskDelete(int value) {
    if (!widget.tasks.any((task) => task.id == value))
      return;

    setState(() {
      dayCountedHours = TaskHelper.calculateDayHours(widget.tasks);
      widget.tasks.removeWhere((task) => task.id == value);
    });
  }

  //WIDGETS

  Widget _blockHeader() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(TimeHelper.dateToString(widget.taskBlockDate), style: style),
              IconButton(
                icon: Icon(Icons.add),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Color(0xFF3A3A3A)),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                  padding: WidgetStateProperty.all(EdgeInsets.all(10)),
                  shape: WidgetStateProperty.all(CircleBorder()),
                ),
                onPressed: _addTask,
              ),
              Row(
                children: [
                  Text("${dayCountedHours.toStringAsFixed(1)}hr"),
                  SizedBox(width: 10),
                  FutureBuilder(
                    future: ServiceLocator.get<JsonFileService>().read<double>(filename: 'settings.json', key: 'salary_rate'),
                    builder: (context, snapshot){
                      if(snapshot.connectionState == ConnectionState.waiting){
                        return SizedBox(
                          width: 200,
                          height: 200,
                          child: CircularProgressIndicator()
                        );
                      }
                      if(snapshot.hasError){
                        return Text("Salary not found");
                      }

                      var salaryRate = snapshot.data!;
                      var hours = TaskHelper.calculateDayHours(widget.tasks);
                      var salaryPerDay = hours * salaryRate;

                      return Text("(${salaryPerDay.toStringAsFixed(2)} \u{20AC})");
                    }
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _blockContent() {
    List<Widget> widgets = [];

    widgets.add(_blockHeader());

    for (TaskData task in widget.tasks) {
      TaskWidget taskWidget = TaskWidget(task: task, taskController: widget.taskController, onDelete: _deleteTask);
      widget.taskController.taskWidgets.add(taskWidget);
      widgets.add(taskWidget);
    }

    return SingleChildScrollView(child: Column(children: widgets));
  }

  void _onTaskEdit(int value) {
    setState(() {

    });
  }
}