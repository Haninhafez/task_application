import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:task_application/model/task_modal.dart';
import 'package:task_application/model/taskapp.dart';
import 'package:task_application/widgets/list_notes.dart';
import 'package:task_application/widgets/no_tasks.dart';
import 'package:task_application/widgets/task_creator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController task = TextEditingController();
  late DateTime date;
  TaskApp noteApp = TaskApp();

  @override
  void initState() {
    super.initState();
    date = DateTime.now();
  }

  @override
  void dispose() {
    task.dispose();
    super.dispose();
  }

  void onchange() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Tasks",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
        ),
        backgroundColor: Color(0xff9EF3E3),
      ),
      body: Column(
        children: [
          Expanded(
            child: noteApp.boxTask.isEmpty
                ? Center(child: NoTasks())
                : ListNotes(
                    tasks: noteApp.boxTask,
                    onchange: (List<Task> p1) => onchange(),
                  ),
          ),

          TaskCreator(
            task: task,
            onchange: (Task task) {
              onchange();
              noteApp.addTask(task);
            },
          ),
        ],
      ),
    );
  }
}
