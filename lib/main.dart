import 'package:fabro_timer/widgets/Pages/Home/HomePage.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskContainer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  debugPaintSizeEnabled = false;
  print("app is started");
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  static const String title = 'FabroTimer';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      theme: ThemeData(colorScheme: ColorScheme.dark(brightness: Brightness.dark)),
      home: const HomePage(title: title),
      // home: TaskContainer(),
    );
  }
}
