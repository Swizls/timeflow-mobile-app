import 'package:fabro_timer/Models/TaskModel.dart';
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

  @override
  void initState() {
    super.initState();
    authenticationPage = AuthenticationPage(authenticationService: widget.authenticationService);
    authenticationPage?.onAuthSuccess = updateState;
  }

  void updateState() => setState(() {});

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
      return _mainHome();
    else
      return _authPage();
  }

  Scaffold _authPage() {
    return Scaffold(
        appBar: _appBar(),
        body: authenticationPage,
    );
  }

  DefaultTabController _mainHome() {
    return DefaultTabController(
    length: 3,
    child: Scaffold(
      drawer: Drawer(
        width: 200,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
        child: SafeArea(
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
                        child: FutureBuilder(
                          future: ConfigService.getSalaryRate(),
                          builder: (context, asyncSnapshot) {
                            if(asyncSnapshot.connectionState == ConnectionState.waiting){
                              return Center(
                                child: SizedBox(
                                    width: 200,
                                    height: 200,
                                    child: CircularProgressIndicator()
                                ),
                              );
                            }

                            if(asyncSnapshot.hasError){
                              return Text("Salary not found");
                            }

                            final double salary = asyncSnapshot.data!;

                            return TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                              controller: TextEditingController(text: salary.toString()),
                              textAlign: TextAlign.center,
                              onChanged: (value) async{
                                if(value.isEmpty)
                                  return;

                                value = value.replaceAll(",", ".");

                                await widget.configService.setSalaryRate(double.parse(value));
                              },
                            );
                          }
                        )
                    ),
                    Text("\u{20AC}/h"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      resizeToAvoidBottomInset: true,
      appBar: _appBar(),
      body: _body(),
      bottomNavigationBar: _tapBar(),
    ),
  );
  }

  AppBar _appBar() {
    return AppBar(
        centerTitle: true,
        title: Text(App.title),
    );
  }

  //WIDGETS
  TabBarView _body() {
    TaskController controller = TaskController(TaskModel());

    return TabBarView(children: [
      TimerPage(),
      TaskPage(taskController: controller),
      StatisticPage(taskController: controller, configService: widget.configService)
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