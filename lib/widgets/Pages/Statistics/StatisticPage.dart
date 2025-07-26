import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Helpers/TaskHelper.dart';
import 'package:flutter/material.dart';

class StatisticPage extends StatelessWidget{
  static const int WORK_HOURS_IN_WEEK = 40;
  static const int WORK_HOURS_IN_MONTH = 160;

  //STYLE
  static const double INNER_PADDING = 8;
  static const double ICON_SIZE = 50;
  static const double TOP_BAR_BORDER_RADIUS = 25;

  final TextStyle numbersStyle = TextStyle(fontSize: 50);

  final TaskController taskController;

  StatisticPage({super.key, required this.taskController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          clipBehavior: Clip.antiAlias,
          child: Container(
            padding: EdgeInsets.all(INNER_PADDING),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(TOP_BAR_BORDER_RADIUS)),
              border: Border.all(
                color: Colors.white10,
                width: 2
              )
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 30,
              children: [
                TextButton(onPressed: () {}, child: Text("Year")),
                TextButton(onPressed: () {}, style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.white), foregroundColor: WidgetStateProperty.all(Colors.black)), child: Text("Month")),
                TextButton(onPressed: () {}, child: Text("Week")),
              ],
            ),
          ),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _hoursBlock(),
              SizedBox(width: 50,),
              _paymentBlock(),
            ],
          ),
        ),
      ],
    );
  }

  //WIDGETS

  FutureBuilder<List<TaskData>> _paymentBlock() {
    return FutureBuilder<List<TaskData>>(
        future: taskController.getTasksInTimePeriod(DateTime.now().subtract(Duration(days: 7)), DateTime.now()),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return CircularProgressIndicator();
          }
          if(snapshot.hasError){
            return Text("Error");
          }

          final tasks = snapshot.data!;
          final hours = TaskHelper.calculateWeekHours(tasks);

          return _blockBuilder(Icons.monetization_on, "${TaskHelper.calculateSalary(hours)}\u{20AC}");
        }
    );
  }

  FutureBuilder<List<TaskData>> _hoursBlock() {
    return FutureBuilder<List<TaskData>>(
        future: taskController.getTasksInTimePeriod(DateTime.now().subtract(Duration(days: 7)), DateTime.now()),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return CircularProgressIndicator();
          }
          if(snapshot.hasError){
            return Text("Error");
          }
          final tasks = snapshot.data!;

          return _blockBuilder(Icons.access_time_filled, "${TaskHelper.calculateWeekHours(tasks).toStringAsFixed(1)}/$WORK_HOURS_IN_MONTH");
        }
    );
  }

  Column _blockBuilder(IconData icon, String text) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: ICON_SIZE,),
        Text(text, style: numbersStyle,),
      ],
    );
  }
}