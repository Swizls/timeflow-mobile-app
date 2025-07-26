import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Helpers/TaskHelper.dart';
import 'package:flutter/material.dart';

enum TimePeriod{
  year,
  month,
  week
}

class StatisticPage extends StatefulWidget{
  final TaskController taskController;

  StatisticPage({super.key, required this.taskController});

  @override
  State<StatisticPage> createState() => _StatisticPageState();
}

class _StatisticPageState extends State<StatisticPage> {
  static const int WORK_HOURS_IN_WEEK = 40;
  static const int WORK_HOURS_IN_MONTH = 160;
  static const int WORK_HOURS_IN_YEAR = 800;

  static const int WEEK_TIME_PERIOD_IN_DAYS = 7;
  static const int MONTH_TIME_PERIOD_IN_DAYS = 30;
  static const int YEAR_TIME_PERIOD_IN_DAYS = 365;

  //STYLE
  static const double INNER_PADDING = 8;
  static const double ICON_SIZE = 50;
  static const double TOP_BAR_BORDER_RADIUS = 25;

  final List<String> labels = ['Year', 'Month', 'Week'];
  final TextStyle numbersStyle = TextStyle(fontSize: 50);

  TimePeriod selectedTimePeriod = TimePeriod.month;
  int selectedIndex = 1;
  int currentTimePeriodInDays = MONTH_TIME_PERIOD_IN_DAYS;

  String get workHoursInPeriodText {
    switch(selectedTimePeriod){
      case TimePeriod.year:
        return "$WORK_HOURS_IN_YEAR";
      case TimePeriod.month:
        return "$WORK_HOURS_IN_MONTH";
      case TimePeriod.week:
        return "$WORK_HOURS_IN_WEEK";
    }
  }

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
            child: ToggleButtons(
              borderColor: Colors.black12,
              borderRadius: BorderRadius.all(Radius.circular(25)),
              isSelected: List.generate(labels.length, (index) => index == selectedIndex),
              onPressed: (index) {
                setState(() {
                  selectedIndex = index;

                  switch(index){
                    case 0:
                      selectedTimePeriod = TimePeriod.year;
                      currentTimePeriodInDays = YEAR_TIME_PERIOD_IN_DAYS;
                      break;
                    case 1:
                      selectedTimePeriod = TimePeriod.month;
                      currentTimePeriodInDays = MONTH_TIME_PERIOD_IN_DAYS;
                      break;
                    case 2:
                      selectedTimePeriod = TimePeriod.week;
                      currentTimePeriodInDays = WEEK_TIME_PERIOD_IN_DAYS;
                      break;
                  }
                });
              },
              children: [
                Text(labels[0]),
                Text(labels[1]),
                Text(labels[2])
              ]
            ),
          ),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _hoursBlock(),
              SizedBox(height: 50,),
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
        future: widget.taskController.getTasksInTimePeriod(DateTime.now().subtract(Duration(days: currentTimePeriodInDays)), DateTime.now()),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return CircularProgressIndicator();
          }
          if(snapshot.hasError){
            return Text("Error");
          }

          final tasks = snapshot.data!;
          final hours = TaskHelper.calculateMultipleDays(tasks);

          return _blockBuilder(Icons.monetization_on, "${TaskHelper.calculateSalary(hours).toStringAsFixed(2)}\u{20AC}");
        }
    );
  }

  FutureBuilder<List<TaskData>> _hoursBlock() {
    DateTime now = DateTime.now();
    
    DateTime startDate = DateTime(now.year, now.month, now.day - 7);
    DateTime endDate = DateTime(now.year, now.month, now.day);

    return FutureBuilder<List<TaskData>>(
        future: widget.taskController.getTasksInTimePeriod(startDate, endDate),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return CircularProgressIndicator();
          }
          if(snapshot.hasError){
            return Text("Error");
          }
          final tasks = snapshot.data!;

          return _blockBuilder(Icons.access_time_filled, "${TaskHelper.calculateMultipleDays(tasks).toStringAsFixed(1)}/$workHoursInPeriodText");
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