import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/add_task_card.dart';
import '../widgets/empty_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/todo_tile.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Todo> todos = [];

  final TextEditingController taskController = TextEditingController();

  final TextEditingController searchController = TextEditingController();

  Priority selectedPriority = Priority.high;

  String searchQuery = "";

  List<Todo> get filteredTodos {
    List<Todo> list = todos.where((todo) {
      return todo.title.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    list.sort((a, b) {
      final priorityCompare = a.priority.sortValue.compareTo(
        b.priority.sortValue,
      );

      if (priorityCompare != 0) {
        return priorityCompare;
      }

      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });

    return list;
  }

  void addTask() {
    final title = taskController.text.trim();

    if (title.isEmpty) {
      showMessage("Task title cannot be empty.");
      return;
    }

    final exists = todos.any(
      (todo) => todo.title.toLowerCase() == title.toLowerCase(),
    );

    if (exists) {
      showMessage("Task already exists.");
      return;
    }

    setState(() {
      todos.add(Todo(title: title, priority: selectedPriority));

      taskController.clear();
      selectedPriority = Priority.high;
    });
  }

  void toggleTask(Todo todo) {
    setState(() {
      todo.isCompleted = !todo.isCompleted;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    taskController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo App"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SearchBarWidget(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              AddTaskCard(
                controller: taskController,
                selectedPriority: selectedPriority,
                onPriorityChanged: (priority) {
                  if (priority == null) return;

                  setState(() {
                    selectedPriority = priority;
                  });
                },
                onAdd: addTask,
              ),

              const SizedBox(height: 24),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Tasks",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),

              const SizedBox(height: 12),

              if (filteredTodos.isEmpty)
                const EmptyWidget()
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredTodos.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final todo = filteredTodos[index];

                    return TodoTile(
                      todo: todo,
                      onToggle: () => toggleTask(todo),
                    );
                  },
                ),

              const SizedBox(height: 24),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text(
                            "Total",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("${todos.length}"),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "Completed",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("${todos.where((t) => t.isCompleted).length}"),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "Pending",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("${todos.where((t) => !t.isCompleted).length}"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
