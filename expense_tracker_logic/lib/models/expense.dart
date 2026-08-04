enum ExpenseCategory {
  food,
  transportation,
  shopping,
  entertainment,
}

class Expense {
  final String title;
  final double amount;
  final ExpenseCategory category;

  Expense({
    required this.title,
    required this.amount,
    required this.category,
  });
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get displayName {
    switch (this) {
      case ExpenseCategory.food:
        return "Food";

      case ExpenseCategory.transportation:
        return "Transportation";

      case ExpenseCategory.shopping:
        return "Shopping";

      case ExpenseCategory.entertainment:
        return "Entertainment";
    }
  }
}