import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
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
        taskStartTime: DateTime(1970, 1, 1, 1, 1),
        taskEndTime: DateTime(1970, 1, 1, 2, 1)
    ));
    await DatabaseController.insertTask(dataModel: TaskData(id: 100,
        description: "Test 2",
        taskStartTime: DateTime(1970, 1, 3, 1, 1),
        taskEndTime: DateTime(1970, 1, 3, 3, 54)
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
        length: 2,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: AppBar(centerTitle: true, title: Text(title)),
          body: TabBarView(children: [
            TimerPage(),
            TaskPage(taskController: TaskController(TaskModel())),
          ]),
          bottomNavigationBar: TabBar(
            dividerHeight: 0,
            tabs: [
              Tab(text: "Timer", icon: Icon(Icons.alarm)),
              Tab(text: "History", icon: Icon(Icons.book)),
            ],),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
