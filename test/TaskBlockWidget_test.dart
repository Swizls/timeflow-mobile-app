import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/SharedPreferencesService.dart';
import 'package:fabro_timer/Services/SynchronizationService.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mocks/MockTaskModel.dart';

void main() {
  testWidgets('Task block UI update test when task is deleted', (WidgetTester tester) async {
    final TaskModel taskModel = MockTaskModel();
    final SharedPreferencesService prefsService = SharedPreferencesService(await SharedPreferences.getInstance());
    final TaskController taskController = TaskController(taskModel, SynchronizationService(taskModel, prefsService));

    final task = TaskData(id: 1000, description: "description", taskStartTime: DateTime(2025, 1, 1, 8), taskEndTime: DateTime(2025, 1, 1, 10), isSynced: false);

    await taskController.addTask(task);

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return TaskBlock(
              tasks: [task],
              taskController: taskController,
            );
          },
        ),
      ),
    );

    expect(find.text('description'), findsOneWidget);

    taskController.deleteTask(task.id!);

    await tester.pump();

    expect(find.text('description'), findsNothing);
  });
}
