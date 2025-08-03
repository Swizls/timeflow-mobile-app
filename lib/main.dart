import 'package:fabro_timer/Services/AuthenticationService.dart';
import 'package:flutter/foundation.dart';
import 'package:fabro_timer/DatabaseController.dart';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'App.dart';
import 'Services/ConfigService.dart';
import 'Services/SharedPreferencesService.dart';

void main() async {
  if(kIsWeb){
    databaseFactory = databaseFactoryFfiWeb;
  }

  var databaseController = DatabaseController();
  await databaseController.create();

  var prefsService = SharedPreferencesService();
  await prefsService.init();

  runApp(App(configService: ConfigService(), authenticationService: AuthenticationService(prefsService),));
}
