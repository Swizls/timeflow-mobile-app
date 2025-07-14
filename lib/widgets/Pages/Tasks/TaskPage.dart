import 'package:fabro_timer/widgets/Pages/Tasks/TaskContainer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';import '../../../DataModels/TaskDataModel.dart';


import '../../../DatabaseController.dart';

class TaskPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    if(kIsWeb) {
      DatabaseController.insertTask(dataModel: TaskDataModel(id: 100,
          description: "Test",
          taskStartTime: DateTime(1970, 1, 1, 1, 1),
          taskEndTime: DateTime(1970, 1, 1, 2, 1)
      ));
      DatabaseController.insertTask(dataModel: TaskDataModel(id: 100,
          description: "Test",
          taskStartTime: DateTime(1970, 1, 3, 1, 1),
          taskEndTime: DateTime(1970, 1, 3, 3, 54)
      ));
    }
    return TaskContainer();
  }
}