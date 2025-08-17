import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/Helpers/TaskHelper.dart';
import 'package:fabro_timer/Services/FileServices/JsonFileService.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/widgets/Pages/Statistics/StatisticElement.dart';
import 'package:flutter/material.dart';

enum TimePeriod{
  year,
  month,
  week
}

class StatisticPage extends StatefulWidget{
  final TaskController taskController;
  final JsonFileService configService;

  const StatisticPage({super.key, required this.taskController, required this.configService});

  @override
  State<StatisticPage> createState() => _StatisticPageState();
}

class _StatisticPageState extends State<StatisticPage> {
  static const int WORK_HOURS_IN_WEEK = 40;
  static const int WORK_HOURS_IN_MONTH = 160;
  static const int WORK_HOURS_IN_YEAR = 2000;

  static const int WEEK_TIME_PERIOD_IN_DAYS = 7;
  static const int MONTH_TIME_PERIOD_IN_DAYS = 30;
  static const int YEAR_TIME_PERIOD_IN_DAYS = 365;

  //Style
  final TextStyle navBarStyle = TextStyle(fontSize: 25);

  final List<String> labels = ['Year', 'Month', 'Week'];

  TimePeriod selectedTimePeriod = TimePeriod.month;
  int selectedIndex = 1;
  int currentTimePeriodInDays = MONTH_TIME_PERIOD_IN_DAYS;

  String get workHoursInPeriodText {
    switch (selectedTimePeriod) {
      case TimePeriod.year:
        return "$WORK_HOURS_IN_YEAR";
      case TimePeriod.month:
        return "$WORK_HOURS_IN_MONTH";
      case TimePeriod.week:
        return "$WORK_HOURS_IN_WEEK";
    }
  }

  @override
  void initState(){
    super.initState();

    widget.configService.onSalaryRateChanged = onSalaryRateChanged;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _statisticBlocks(),
        _navBar(),
        SizedBox(height: 50,)
      ],
    );
  }

  Expanded _statisticBlocks(){
    DateTime now = DateTime.now();
    DateTime startDate = DateTime(now.year, now.month, 1);
    DateTime endDate = DateTime(now.year, now.month, 31);

    switch(selectedTimePeriod){
      case TimePeriod.year:
        startDate = DateTime(now.year, 1, 1);
        endDate = DateTime(now.year, 12, 30);
        break;
      case TimePeriod.month:
        startDate = DateTime(now.year, now.month, 1);
        endDate = DateTime(now.year, now.month, DateUtils.getDaysInMonth(now.year, now.month));
        break;
      case TimePeriod.week:
        startDate = DateTime(now.year, now.month, now.day - now.weekday);
        endDate = DateTime(now.year, now.month, now.day + (DateTime.daysPerWeek - now.weekday));
        break;
    }

    return Expanded(
        child: FutureBuilder(
          future: widget.taskController.getTasksInTimePeriod(startDate, endDate),
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(
                child: SizedBox(
                    width: 200,
                    height: 200,
                    child: CircularProgressIndicator()
                ),
              );
            }
            if(snapshot.hasError){
              return Text("Tasks in given period not found");
            }

            final tasks = snapshot.data!;
            final double hours = TaskHelper.calculateMultipleDays(tasks);

            return FutureBuilder(
                future: ServiceLocator.get<JsonFileService>().read<double>(filename: 'settings.json',key: 'salary_rate'),
                builder: (context, snapshot){
                  if(snapshot.connectionState == ConnectionState.waiting){
                    return Center(
                      child: SizedBox(
                          width: 200,
                          height: 200,
                          child: CircularProgressIndicator()
                      ),
                    );
                  }
                  if(snapshot.hasError){
                    return Text("Salary not found");
                  }

                  final double salary = snapshot.data!;

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      StatisticElement(timePeriod: selectedTimePeriod, tasks: tasks, icon: Icons.access_time_filled, text: "${hours.toStringAsFixed(1)}/$workHoursInPeriodText",),
                      SizedBox(height: 50,),
                      StatisticElement(timePeriod: selectedTimePeriod, tasks: tasks, icon: Icons.euro, text: "${salary.toStringAsFixed(2)}",),
                    ],
                  );
                }
            );
          }
        ),
      );
  }

  Material _navBar() {
    return Material(
        clipBehavior: Clip.antiAlias,
        child: ToggleButtons(
            borderRadius: BorderRadius.all(Radius.circular(25)),
            constraints: BoxConstraints(minHeight: 50, minWidth: 100, maxWidth: 200),
            textStyle: navBarStyle,
            isSelected: List.generate(
                labels.length, (index) => index == selectedIndex),
            onPressed: (index) {
              setState(() {
                selectedIndex = index;

                switch (index) {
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
      );
  }

  void onSalaryRateChanged() {
    if(!mounted)
      return;

    setState(() {});
  }
}