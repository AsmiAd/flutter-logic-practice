import 'package:flutter/material.dart';
import '../models/todo.dart';

class TodoTile extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;

  const TodoTile({super.key, required this.todo, required this.onToggle});

  Color get priorityColor {
    switch (todo.priority) {
      case Priority.high:
        return Colors.red;

      case Priority.medium:
        return Colors.orange;

      case Priority.low:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) => onToggle(),
        ),

        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
            fontWeight: FontWeight.w600,
          ),
        ),

        subtitle: Text(todo.isCompleted ? "Completed" : "Pending"),

        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: priorityColor.withOpacity(.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            todo.priority.displayName,
            style: TextStyle(color: priorityColor, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
