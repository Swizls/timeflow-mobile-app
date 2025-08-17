import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/Services/FileServices/SharedPreferencesService.dart';
import 'package:fabro_timer/Services/SalaryService.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mocks/MockFileService.dart';
import 'mocks/MockSynchronizationService.dart';
import 'mocks/MockTaskModel.dart';

void main() {
  testWidgets('Task block UI update test when task is deleted', (WidgetTester tester) async {
    final TaskModel taskModel = MockTaskModel();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final SharedPreferencesService prefsService = SharedPreferencesService(prefs);
    final SalaryService salaryService = SalaryService(prefsService);
    final TaskController taskController = TaskController(taskModel, MockSynchronizationService(taskModel, prefsService, MockFileService()), MockFileService());

    final task = TaskData(id: 1000, description: "test", taskStartTime: DateTime(2025, 1, 1, 8), taskEndTime: DateTime(2025, 1, 1, 10), isSynced: false);

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return TaskBlock(
              tasks: [task],
              taskController: taskController,
              salaryService: salaryService,
            );
          },
        ),
      ),
    );

    expect(find.byType(TaskWidget), findsOneWidget);

    await tester.drag(find.byType(TaskWidget), const Offset(500, 0));
    await tester.pumpAndSettle(Duration(seconds: 3));

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle(Duration(seconds: 3));

    expect(find.text("test"), findsNothing);
  });
}
