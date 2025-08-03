import 'package:fabro_timer/DataModels/TaskDataModel.dart';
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

  var prefsService = SharedPreferencesService();
  prefsService.init();

  runApp(App(configService: ConfigService(), authenticationService: AuthenticationService(prefsService),));
}
