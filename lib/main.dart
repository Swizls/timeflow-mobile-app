import 'package:fabro_timer/widgets/Pages/Tasks/TaskContainer.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskPage.dart';
import 'package:fabro_timer/widgets/Pages/Timer/TimerPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  debugPaintSizeEnabled = false;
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
      color: Colors.black12,
      theme: ThemeData(colorScheme: selectedTheme),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(centerTitle: true, title: Text(title)),
          body: TabBarView(children: [
            TimerPage(),
            TaskPage(),
          ]),
          bottomNavigationBar: TabBar(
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
