enum Priority { high, medium, low }

class Todo {
  final String title;
  final Priority priority;
  bool isCompleted;

  Todo({required this.title, required this.priority, this.isCompleted = false});
}

extension PriorityExtension on Priority {
  String get displayName {
    switch (this) {
      case Priority.high:
        return 'High';
      case Priority.medium:
        return 'Medium';
      case Priority.low:
        return 'Low';
    }
  }

  int get sortValue {
    switch (this) {
      case Priority.high:
        return 1;
      case Priority.medium:
        return 2;
      case Priority.low:
        return 3;
    }
  }
}
