import 'package:flutter/material.dart';
import '../models/expense.dart';

class CategorySummary extends StatelessWidget {
  final List<Expense> expenses;

  const CategorySummary({
    super.key,
    required this.expenses,
  });

  int count(ExpenseCategory category) {
    return expenses.where((e) => e.category == category).length;
  }

  Widget buildCard(
    String title,
    int value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Card(
        elevation: 0,
        color: color.withOpacity(.08),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 8),
              Text(
                value.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 4),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Category Summary",
          style: Theme.of(context).textTheme.titleLarge,
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            buildCard(
              "Food",
              count(ExpenseCategory.food),
              Icons.restaurant,
              Colors.orange,
            ),
            const SizedBox(width: 8),
            buildCard(
              "Transport",
              count(ExpenseCategory.transportation),
              Icons.directions_car,
              Colors.blue,
            ),
          ],
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            buildCard(
              "Shopping",
              count(ExpenseCategory.shopping),
              Icons.shopping_bag,
              Colors.purple,
            ),
            const SizedBox(width: 8),
            buildCard(
              "Entertainment",
              count(ExpenseCategory.entertainment),
              Icons.movie,
              Colors.red,
            ),
          ],
        ),
      ],
    );
  }
}