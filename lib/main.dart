import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/AuthenticationService.dart';
import 'package:fabro_timer/Services/SalaryService.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/Services/SynchronizationService.dart';
import 'package:flutter/foundation.dart';
import 'package:fabro_timer/DatabaseController.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'App.dart';
import 'Globals.dart';
import 'Services/FileServices/JsonFileService.dart';
import 'Services/FileServices/SharedPreferencesService.dart';

void main() async {
  if(kIsWeb){
    databaseFactory = databaseFactoryFfiWeb;
  }

  var databaseController = DatabaseController();
  await databaseController.create();

  await dotenv.load();
  Globals.ApiUrl = kReleaseMode ? dotenv.env['API_URL'] : dotenv.env['DEVELOPMENT_API_URL'];

  await _createAndRegisterServices();

  runApp(App(salaryService: ServiceLocator.get<SalaryService>()));

  if(ServiceLocator.get<AuthenticationService>().isAuthenticated)
    await ServiceLocator.get<SynchronizationService>().sync();
}

Future<void> _createAndRegisterServices() async{
  var prefsService = SharedPreferencesService(await SharedPreferences.getInstance());
  var authService = AuthenticationService(prefsService);
  var jsonFileService = JsonFileService();
  var syncService = SynchronizationService(TaskModel(), prefsService, jsonFileService);
  var salaryService = SalaryService(jsonFileService);

  await salaryService.init();

  ServiceLocator.register(prefsService);
  ServiceLocator.register(syncService);
  ServiceLocator.register(authService);
  ServiceLocator.register(jsonFileService);
  ServiceLocator.register(salaryService);
}