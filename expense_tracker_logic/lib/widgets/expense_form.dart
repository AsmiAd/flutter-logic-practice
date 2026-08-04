import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseForm extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController amountController;
  final ExpenseCategory selectedCategory;
  final ValueChanged<ExpenseCategory?> onCategoryChanged;
  final VoidCallback? onAdd;

  const ExpenseForm({
    super.key,
    required this.titleController,
    required this.amountController,
    required this.selectedCategory,
    required this.onCategoryChanged,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Add Expense", style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: 16),

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Expense Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
                prefixText: "Rs. ",
              ),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<ExpenseCategory>(
              value: selectedCategory,
              decoration: const InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(),
              ),
              items: ExpenseCategory.values.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category.displayName),
                );
              }).toList(),
              onChanged: onCategoryChanged,
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: const Text("Add Expense"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
