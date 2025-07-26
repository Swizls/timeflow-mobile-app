import 'package:fabro_timer/DataModels/TaskDataModel.dart';
import 'package:fabro_timer/widgets/Forms/FormInteractionStrategies/IFormInteractionStrategy.dart';

import '../../../Controllers/TaskController.dart';

class EditTaskStrategy implements IFormInteractionStrategy {
  final TaskData task;
  final TaskController taskController;

  EditTaskStrategy(this.task, this.taskController);

  @override
  void execute() {
    taskController.editTask(task);
  }
}