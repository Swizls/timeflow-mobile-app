import 'package:date_field/date_field.dart';
import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/widgets/Forms/FormInteractionStrategies/IFormInteractionStrategy.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../DataModels/TaskDataModel.dart';

class TaskForm extends StatefulWidget {
  final TaskData taskData;

  final TaskController taskController;
  final TextEditingController descriptionTextController;
  final IFormInteractionStrategy strategy;

  TaskForm({super.key, required this.taskData, required this.taskController, required, required this.strategy}) :
      descriptionTextController = TextEditingController(text: taskData.description);

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {

  DateTime taskNewStartTime = DateTime.now();
  DateTime taskNewEndTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    taskNewStartTime = widget.taskData.taskStartTime;
    taskNewEndTime = widget.taskData.taskEndTime;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Edit Task"),
      content: Form(
        autovalidateMode: AutovalidateMode.always,
        child: SizedBox(
          width: 250,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  _timePicker(widget.taskData.taskStartTime, 'Start time', (value) {
                    taskNewStartTime = value!;
                  }),
                  SizedBox(width: 10),
                  Text(':'),
                  SizedBox(width: 10),
                  _timePicker(widget.taskData.taskEndTime, 'End time', (value) {
                    taskNewEndTime = value!;
                  }),
                ],
              ),
              SizedBox(height: 20),
              _descriptionTextField('Description'),
              SizedBox(height: 20),
              _buttons(context),
            ],
          ),
        ),
      ),
    );
  }

  void _closeDialog(BuildContext context) {
    Navigator.pop(context);
    Navigator.pushNamed(context, '/tasks');
  }

  TaskData getFormData(){
    String description = widget.descriptionTextController.text;
    DateTime taskStartTime = taskNewStartTime;
    DateTime taskEndTime = taskNewEndTime;

    return TaskData(
        id: widget.taskData.id,
        description: description,
        taskStartTime: taskStartTime,
        taskEndTime: taskEndTime
    );
  }

  //WIDGETS

  Widget _timePicker(DateTime date, String label, ValueChanged<DateTime?> onChanged) {
    return Expanded(
      child: DateTimeFormField(
        mode: DateTimeFieldPickerMode.time,
        initialValue: date,
        dateFormat: DateFormat.Hm(),
        decoration: InputDecoration(labelText: label),
        onChanged: onChanged,
      ),
    );
  }

  TextField _descriptionTextField(String label) {
    var textField = TextField(
      controller: widget.descriptionTextController,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
      ),
    );

    return textField;
  }

  Widget _buttons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        //CANCEL BUTTON

        IconButton(
          icon: Icon(Icons.cancel_outlined),
          onPressed: () {
            _closeDialog(context);
          },
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.all(Colors.white),
          ),
        ),

        //SAVE BUTTON

        IconButton(
          icon: Icon(Icons.save),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.white),
            foregroundColor: WidgetStateProperty.all(Colors.black),
          ),
          onPressed: () {
            TaskData newTask = getFormData();
            widget.taskData.description = newTask.description;
            widget.taskData.taskStartTime = newTask.taskStartTime;
            widget.taskData.taskEndTime = newTask.taskEndTime;
            widget.strategy.execute();
            _closeDialog(context);
          },
        ),
      ],
    );
  }
}