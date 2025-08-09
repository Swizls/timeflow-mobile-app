import 'package:fabro_timer/Services/AuthenticationService.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:flutter/foundation.dart';
import 'package:fabro_timer/DatabaseController.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'App.dart';
import 'Services/ConfigService.dart';
import 'Services/SharedPreferencesService.dart';

void main() async {
  if(kIsWeb){
    databaseFactory = databaseFactoryFfiWeb;
  }

  var databaseController = DatabaseController();
  await databaseController.create();

  var prefsService = SharedPreferencesService(await SharedPreferences.getInstance());
  var configService = ConfigService();

  await dotenv.load();
  await configService.init();

  ServiceLocator.register(prefsService);

  runApp(App(configService: configService, authenticationService: AuthenticationService(prefsService),));
}
