import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/Services/SynchronizationService.dart';
import 'package:fabro_timer/widgets/Pages/Authentication/AuthtenticationPage.dart';
import 'package:fabro_timer/widgets/Pages/Statistics/StatisticPage.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskPage.dart';
import 'package:fabro_timer/widgets/Pages/Timer/TimerPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'Controllers/TaskController.dart';
import 'Services/AuthenticationService.dart';
import 'Services/ConfigService.dart';

class App extends StatefulWidget {
  App({super.key, required this.configService, required this.authenticationService});

  final ConfigService configService;
  final AuthenticationService authenticationService;

  static const String title = 'FabroTimer';
  static const ColorScheme darkTheme = ColorScheme.dark(brightness: Brightness.dark);
  static const ColorScheme lightTheme = ColorScheme.light(brightness: Brightness.light);
  static const ColorScheme selectedTheme = darkTheme;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  AuthenticationPage? authenticationPage;

  late double salary;

  @override
  void initState() {
    super.initState();
    authenticationPage = AuthenticationPage(authenticationService: widget.authenticationService);
    authenticationPage?.onAuthSuccess = updateState;
    widget.configService.onSalaryRateChanged = updateState;
    salary = widget.configService.salaryRate;
  }

  Future<void> updateState() async {
    salary = await ConfigService.getSalaryRate();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      color: Colors.black12,
      theme: ThemeData(colorScheme: App.selectedTheme),
      home: _buildHome(),
      debugShowCheckedModeBanner: false,
    );
  }

  //WIDGETS
  Widget _buildHome() {
    if(widget.authenticationService.isAuthenticated || kIsWeb)
      return _buildMainHome();
    else
      return _buildAuthPage();
  }

  Scaffold _buildAuthPage() {
    return Scaffold(
        appBar: _buildAppBar(),
        body: authenticationPage,
    );
  }

  DefaultTabController _buildMainHome() {
    return DefaultTabController(
    length: 3,
    child: Scaffold(
      resizeToAvoidBottomInset: true,
      drawer: _buildDrawer(),
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildTapBar(),
    ),
  );
  }

  Drawer _buildDrawer() {
    return Drawer(
      width: 200,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: _buildDrawerContent(),
        ),
      ),
    );
  }

  Column _buildDrawerContent() {
    return Column(
          children: [
            Text('Settings'),
            SizedBox(height: 20,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                Text("Salary rate"),
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        isDense: true,
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(strokeAlign: 100)
                        ),
                      ),
                      controller: TextEditingController(text: salary.toString()),
                      textAlign: TextAlign.center,
                      onChanged: (value) async{
                        if(value.isEmpty)
                          return;

                        value = value.replaceAll(",", ".");

                        await widget.configService.setSalaryRate(double.parse(value));
                      },
                    ),
                  ),
                ),
                Text("\u{20AC}/h"),
              ],
            ),
          ],
        );
  }

  AppBar _buildAppBar() {
    return AppBar(
        centerTitle: true,
        title: Text(App.title),
    );
  }

  //WIDGETS
  TabBarView _buildBody() {
    TaskController controller = TaskController(TaskModel());

    return TabBarView(children: [
      TimerPage(),
      TaskPage(taskController: controller),
      StatisticPage(taskController: controller, configService: widget.configService)
    ]
    );
  }

  TabBar _buildTapBar() {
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