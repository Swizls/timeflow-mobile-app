import '../../../Controllers/TaskController.dart';
import '../../../DataModels/TaskDataModel.dart';
import 'IFormInteractionStrategy.dart';

class AddTaskStrategy implements IFormInteractionStrategy {
  final TaskData task;
  final TaskController taskController;

  AddTaskStrategy(this.task, this.taskController);

  @override
  void execute() => taskController.addTask(task);
}