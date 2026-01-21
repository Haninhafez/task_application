import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:task_application/model/task_modal.dart';
import 'package:task_application/widgets/task_card.dart';

class ListNotes extends StatefulWidget {
  final Box<Task> tasks;
  final Function(List<Task>) onchange;
  const ListNotes({super.key, required this.tasks, required this.onchange});

  @override
  State<ListNotes> createState() => _ListNotesState();
}

class _ListNotesState extends State<ListNotes> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (BuildContext context, int index) {
        return TaskCard(
          task: widget.tasks.values.toList()[index],
          onchanged: (Task p1) {
            setState(() {
              widget.tasks.deleteAt(index);
            });
            widget.onchange(widget.tasks.values.toList());
          },
        );
      },
      itemCount: widget.tasks.length,
    );
  }
}
