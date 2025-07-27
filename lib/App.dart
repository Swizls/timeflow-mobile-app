import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Statistics/StatisticPage.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskPage.dart';
import 'package:fabro_timer/widgets/Pages/Timer/TimerPage.dart';
import 'package:flutter/material.dart';

import 'Controllers/TaskController.dart';
import 'Services/ConfigService.dart';

class App extends StatelessWidget {
  final double salaryRate;

  const App({super.key, required this.salaryRate});

  static const String title = 'FabroTimer';
  static const ColorScheme darkTheme = ColorScheme.dark(brightness: Brightness.dark);
  static const ColorScheme lightTheme = ColorScheme.light(brightness: Brightness.light);
  static const ColorScheme selectedTheme = darkTheme;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      color: Colors.black12,
      theme: ThemeData(colorScheme: selectedTheme),
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          drawer: _drawer(),
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
              centerTitle: true,
              title: Text(title),
          ),
          body: _body(),
          bottomNavigationBar: _tapBar(),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }

  //WIDGETS

  Drawer _drawer() {
    return Drawer(
      width: 200,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Text('Settings'),
            SizedBox(height: 20,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                Text("Salary rate"),
                SizedBox(
                  width: 50,
                  height: 50,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    controller: TextEditingController(text: salaryRate.toString()),
                    textAlign: TextAlign.center,
                    onChanged: (value) async{
                      await ConfigService.setSalaryRate(double.parse(value));
                    },
                  )
                ),
                Text("\u{20AC}/h"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  TabBarView _body() {
    TaskController controller = TaskController(TaskModel());

    return TabBarView(children: [
      TimerPage(),
      TaskPage(taskController: controller),
      StatisticPage(taskController: controller)
    ]
    );
  }

  TabBar _tapBar() {
    return TabBar(
      dividerHeight: 0,
      tabs: [
        Tab(text: "Timer", icon: Icon(Icons.alarm)),
        Tab(text: "History", icon: Icon(Icons.book)),
        Tab(text: "Statistics", icon: Icon(Icons.stacked_line_chart)),
      ],
    );
  }
}