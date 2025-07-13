import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TimerModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';

class TaskContainer extends StatelessWidget{
  final TimerModel _model;

  TaskContainer({super.key}) : _model = TimerModel();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: FutureBuilder<List<TaskDataModel>>(
          future: _model.getTasks(),
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return CircularProgressIndicator();
            }
            if(snapshot.hasError){
              return Text("Error");
            }
            final tasks = snapshot.data!;
            return ListView(
              children: [TaskBlock(tasks: tasks)],
            );
          }
        ),
      )
    );
  }
}