import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/Models/TaskModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/Task.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_test/flutter_test.dart';

import 'mocks/MockFileService.dart';
import 'mocks/MockSynchronizationService.dart';
import 'mocks/MockTaskModel.dart';

void main() {
  testWidgets('Task block UI update test when task is deleted', (WidgetTester tester) async {
    print("Test started");

    final TaskModel taskModel = MockTaskModel();
    final TaskController taskController = TaskController(taskModel, MockSynchronizationService(taskModel, MockFileService()));

    final task = TaskData(id: 1000, description: "test 1", taskStartTime: DateTime(2025, 1, 1, 8), taskEndTime: DateTime(2025, 1, 1, 10), isSynced: false);

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return TaskBlock(
              tasks: [],
              taskController: taskController,
            );
          },
        ),
      ),
    );

    expect(find.text('test 1'), findsNothing);

    await taskController.addTask(task);
    await tester.pump();

    expect(find.text('test 1'), findsOneWidget);
    print("Created task founded");

    await tester.drag(find.byType(TaskWidget), const Offset(-500, 0));
    print("Task swiped");
    await tester.pumpAndSettle(const Duration(seconds: 3));

    await tester.tap(find.byType(Slidable));
    print("Delete button tapped");
    await tester.pumpAndSettle(const Duration(seconds: 3));

    expect(find.text('test 1'), findsNothing);
  });
}
