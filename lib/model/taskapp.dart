import 'package:hive/hive.dart';
import 'package:task_application/model/task_modal.dart';

class TaskApp {
  final Box<Task> boxTask = Hive.box<Task>('tasks');

  void addTask(Task newTask) {
    boxTask.add(newTask);
  }

  void removeTask(Task task) {
    task.delete();
  }

  void updateTask(Task task) {
    task.isCompleted = !task.isCompleted;
    task.save();
  }
}
