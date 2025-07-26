import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Statistics/StatisticPage.dart';
import 'package:flutter/foundation.dart';
import 'package:fabro_timer/DatabaseController.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskPage.dart';
import 'package:fabro_timer/widgets/Pages/Timer/TimerPage.dart';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'Controllers/TaskController.dart';

void main() async {
  if(kIsWeb){
    databaseFactory = databaseFactoryFfiWeb;
  }

  var databaseController = DatabaseController();
  await databaseController.create();

  if(kIsWeb) {
    await DatabaseController.insertTask(dataModel: TaskData(id: -1,
        description: "Test 1",
        taskStartTime: DateTime(2025, 4, 1, 1, 1),
        taskEndTime: DateTime(2025, 4, 1, 2, 1)
    ));
    await DatabaseController.insertTask(dataModel: TaskData(id: 100,
        description: "Test 2",
        taskStartTime: DateTime(2025, 7, 25, 8),
        taskEndTime: DateTime(2025, 7, 25, 13, 54)
    ));

    await DatabaseController.insertTask(dataModel: TaskData(id: 100,
        description: "Test 2",
        taskStartTime: DateTime(2025, 7, 24, 8),
        taskEndTime: DateTime(2025, 7, 24, 13, 54)
    ));
    await DatabaseController.insertTask(dataModel: TaskData(id: 100,
        description: "Test 2",
        taskStartTime: DateTime(2025, 7, 2, 8),
        taskEndTime: DateTime(2025, 7, 2, 13, 54)
    ));
    await DatabaseController.insertTask(dataModel: TaskData(id: 100,
        description: "Test 2",
        taskStartTime: DateTime(2025, 6, 30, 8),
        taskEndTime: DateTime(2025, 6, 30, 13, 54)
    ));
  }

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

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
          resizeToAvoidBottomInset: true,
          appBar: AppBar(centerTitle: true, title: Text(title)),
          body: _body(),
          bottomNavigationBar: _tapBar(),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }

  //WIDGETS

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
