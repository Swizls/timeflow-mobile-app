import 'package:date_field/date_field.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../DataModels/TaskDataModel.dart';

class TaskEditForm extends StatefulWidget {
  final TaskData taskData;
  final TextEditingController descriptionTextController;

  DateTime taskNewStartTime;
  DateTime taskNewEndTime;

  TaskEditForm({super.key, required task}) :
      taskData = task,
      descriptionTextController = TextEditingController(text: task.description),
      taskNewStartTime = task.taskStartTime,
      taskNewEndTime = task.taskEndTime;

  @override
  State<TaskEditForm> createState() => _TaskEditFormState();
}

class _TaskEditFormState extends State<TaskEditForm> {
  final TaskModel model = TaskModel();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Edit Task"),
      content: SizedBox(
        height: 200,
        width: 350,
        child: Column(
          children: [
            Row(
              children: [
                _timePicker(widget.taskNewStartTime, 'Start time', (value) {
                  setState(() {
                    widget.taskNewStartTime = value!;
                  });
                }),
                SizedBox(width: 10),
                Text(':'),
                SizedBox(width: 10),
                _timePicker(widget.taskNewEndTime, 'End time', (value) {
                  setState(() {
                    widget.taskNewEndTime = value!;
                  });
                }),
              ],
            ),
            SizedBox(height: 20),
            _descriptionTextField('Description'),
            SizedBox(height: 50),
            _buttons(context),
          ],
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

  Widget _timePicker(DateTime date, String label, Function(DateTime? value) callback) {
    return Expanded(
      child: DateTimeFormField(
        mode: DateTimeFieldPickerMode.time,
        initialValue: date,
        dateFormat: DateFormat.Hm(),
        decoration: InputDecoration(labelText: label),
        onChanged: callback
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
            model.editTask(_getFormData());
            _closeDialog(context);
          },
          child: Text("Save"),
        ),
      ],
    );
  }
}