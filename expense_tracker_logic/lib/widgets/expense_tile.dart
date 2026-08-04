import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseTile extends StatelessWidget {
  final Expense expense;

  const ExpenseTile({
    super.key,
    required this.expense,
  });

  IconData get icon {
    switch (expense.category) {
      case ExpenseCategory.food:
        return Icons.restaurant;

      case ExpenseCategory.transportation:
        return Icons.directions_car;

      case ExpenseCategory.shopping:
        return Icons.shopping_bag;

      case ExpenseCategory.entertainment:
        return Icons.movie;
    }
  }

  Color get color {
    switch (expense.category) {
      case ExpenseCategory.food:
        return Colors.orange;

      case ExpenseCategory.transportation:
        return Colors.blue;

      case ExpenseCategory.shopping:
        return Colors.purple;

      case ExpenseCategory.entertainment:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(.15),
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(expense.title),
        subtitle: Text(expense.category.displayName),
        trailing: Text(
          "Rs. ${expense.amount.toStringAsFixed(2)}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}