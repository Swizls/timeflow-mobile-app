import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/FileServices/SharedPreferencesService.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/widgets/Pages/Authentication/AuthtenticationPage.dart';
import 'package:fabro_timer/widgets/Pages/Statistics/StatisticPage.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskPage.dart';
import 'package:fabro_timer/widgets/Pages/Timer/TimerPage.dart';
import 'package:flutter/material.dart';

import 'Controllers/TaskController.dart';
import 'Services/AuthenticationService.dart';
import 'Services/FileServices/JsonFileService.dart';
import 'Services/SynchronizationService.dart';

class App extends StatefulWidget {
  App({super.key, required this.configService, required this.salaryRate});

  final JsonFileService configService;

  double salaryRate = 0;

  static const String title = 'FabroTimer';
  static const ColorScheme darkTheme = ColorScheme.dark(brightness: Brightness.dark);
  static const ColorScheme lightTheme = ColorScheme.light(brightness: Brightness.light);
  static const ColorScheme selectedTheme = darkTheme;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late AuthenticationPage authenticationPage;

  @override
  void initState(){
    super.initState();
    authenticationPage = AuthenticationPage();
    widget.configService.onSalaryRateChanged = updateState;
  }

  Future<void> updateState() async {
    final value = await widget.configService.read<double>(filename: 'settings.json', key: 'salary_rate');
    widget.salaryRate = value ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    FutureBuilder homeFutureBuilder = FutureBuilder(
        future: _buildMainHome(),
        builder: (context, snapshot){
          if(snapshot.hasData){
            return snapshot.data as DefaultTabController;
          }
          else{
            return Container();
          }
        }
    );

    return MaterialApp(
      initialRoute: '/',
      routes: {
        "/home": (context) => homeFutureBuilder,
        "/auth": (context) => authenticationPage,
      },
      color: Colors.black12,
      theme: ThemeData(colorScheme: App.selectedTheme),
      home: ServiceLocator.get<AuthenticationService>().isAuthenticated ? homeFutureBuilder : authenticationPage,
      debugShowCheckedModeBanner: false,
    );
  }

  Future<DefaultTabController> _buildMainHome() async {
    return DefaultTabController(
    length: 3,
    child: Scaffold(
      resizeToAvoidBottomInset: true,
      drawer: _buildDrawer(),
      appBar: _buildAppBar(),
      body: await _buildBody(),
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
            Expanded(
              child: Column(
                children: [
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
                            controller: TextEditingController(text: widget.salaryRate.toString()),
                            textAlign: TextAlign.center,
                            onChanged: (value) async{
                              if(value.isEmpty)
                                return;

                              value = value.replaceAll(",", ".");

                              await widget.configService.write<double>(double.parse(value), filename: 'settings.json',key: 'salary_rate');
                            },
                          ),
                        ),
                      ),
                      Text("\u{20AC}/h"),
                    ],
                  ),
                ],
              ),
            ),
            Builder(
              builder: (context) {
                return OutlinedButton(
                    onPressed: () {
                      ServiceLocator.get<AuthenticationService>().logout();
                      Navigator.pushNamed(context, '/auth');
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Logout"),
                        SizedBox(width: 20,),
                        Icon(Icons.logout),
                      ],
                    )
                );
              }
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
  Future<TabBarView> _buildBody() async {
    TextEditingController taskTextField = TextEditingController();

    TaskController taskController = TaskController(TaskModel(), ServiceLocator.get<SynchronizationService>(), widget.configService);
    TimerController timerController = TimerController(prefService: ServiceLocator.get<SharedPreferencesService>(), taskController: taskController, taskTextField: taskTextField);

    await timerController.initializeTimer();

    return TabBarView(children: [
      TimerPage(timerController: timerController),
      TaskPage(taskController: taskController),
      StatisticPage(taskController: taskController, configService: widget.configService)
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