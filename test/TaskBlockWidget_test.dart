import 'package:fabro_timer/Controllers/TaskController.dart';
import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/widgets/Pages/Tasks/TaskBlock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'mocks/MockTaskModel.dart';

void main() {
  testWidgets('Task block UI update test when all tasks', (WidgetTester tester) async {
    final int startHour = 8;
    final int endHour = 10;

    final task = TaskData(id: 1000, description: "description", taskStartTime: DateTime(2025, 1, 1, startHour), taskEndTime: DateTime(2025, 1, 1, endHour));
    final TaskController taskController = TaskController(MockTaskModel());

    await taskController.addTask(task);

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: Container(
          child: StatefulBuilder(
            builder: (context, setState) {
              return TaskBlock(
                tasks: [task],
                taskController: taskController,
              );
            },
          ),
        ),
      ),
    );

    expect(find.text('description'), findsOneWidget);

    taskController.deleteTask(task.id!);

    await tester.pump();

    expect(find.text('description'), findsNothing);
  });
}
