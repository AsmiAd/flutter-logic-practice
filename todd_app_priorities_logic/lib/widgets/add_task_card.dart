import 'package:flutter/material.dart';
import '../models/todo.dart';

class AddTaskCard extends StatelessWidget {
  final TextEditingController controller;
  final Priority selectedPriority;
  final ValueChanged<Priority?> onPriorityChanged;
  final VoidCallback onAdd;

  const AddTaskCard({
    super.key,
    required this.controller,
    required this.selectedPriority,
    required this.onPriorityChanged,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Add New Task",
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 16),

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Task Title",
                hintText: "Enter task title",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.task_alt),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<Priority>(
              value: selectedPriority,
              decoration: const InputDecoration(
                labelText: "Priority",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.flag),
              ),
              items: Priority.values.map((priority) {
                return DropdownMenuItem(
                  value: priority,
                  child: Text(priority.displayName),
                );
              }).toList(),
              onChanged: onPriorityChanged,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: const Text("Add Task"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
