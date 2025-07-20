import 'package:date_field/date_field.dart';
import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../DataModels/TaskDataModel.dart';

class TaskEditForm extends StatefulWidget {
  final TaskData taskData;
  final TaskBlock taskBlock;

  final TaskController taskController;

  final TextEditingController descriptionTextController;

  DateTime taskNewStartTime;
  DateTime taskNewEndTime;

  TaskEditForm({super.key, required this.taskData, required this.taskBlock, required this.taskController}) :
      descriptionTextController = TextEditingController(text: taskData.description),
      taskNewStartTime = taskData.taskStartTime,
      taskNewEndTime = taskData.taskEndTime;

  @override
  State<TaskEditForm> createState() => _TaskEditFormState();
}

class _TaskEditFormState extends State<TaskEditForm> {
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
                  _timePicker(widget.taskNewStartTime, 'Start time', (value) {
                    widget.taskNewStartTime = value!;
                  }),
                  SizedBox(width: 10),
                  Text(':'),
                  SizedBox(width: 10),
                  _timePicker(widget.taskNewEndTime, 'End time', (value) {
                    widget.taskNewEndTime = value!;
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

  TaskData _getFormData(){
    return TaskData(
        id: widget.taskData.id,
        description: widget.descriptionTextController.text,
        taskStartTime: widget.taskNewStartTime,
        taskEndTime: widget.taskNewEndTime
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
        TextButton(
          onPressed: () {
            _closeDialog(context);
          },
          child: Text("Cancel"),
        ),
        TextButton(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.white),
            foregroundColor: WidgetStateProperty.all(Colors.black),
          ),
          onPressed: () {
            widget.taskController.editTask(_getFormData());
            _closeDialog(context);
          },
          child: Text("Save"),
        ),
      ],
    );
  }
}