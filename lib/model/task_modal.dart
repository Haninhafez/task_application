import 'package:hive/hive.dart';
part 'task_modal.g.dart';

@HiveType(typeId: 1)
class Task extends HiveObject {
  @HiveField(0)
  final String title;
  @HiveField(1)
  bool isCompleted;
  @HiveField(2)
  final DateTime date;
  Task({required this.title, this.isCompleted = false, DateTime? date})
    : date = date ?? DateTime.now();
}
