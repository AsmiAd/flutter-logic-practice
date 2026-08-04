import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../models/income.dart';
import '../widgets/category_summary.dart';
import '../widgets/expense_form.dart';
import '../widgets/expense_tile.dart';
import '../widgets/income_form.dart';
import '../widgets/summary_card.dart';

class ExpenseTrackerScreen extends StatefulWidget {
  const ExpenseTrackerScreen({super.key});

  @override
  State<ExpenseTrackerScreen> createState() =>
      _ExpenseTrackerScreenState();
}

class _ExpenseTrackerScreenState
    extends State<ExpenseTrackerScreen> {

  final List<Income> incomes = [];

  final List<Expense> expenses = [];

  final TextEditingController incomeController =
      TextEditingController();

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController expenseController =
      TextEditingController();

  ExpenseCategory selectedCategory =
      ExpenseCategory.food;

  double get totalIncome {
    return incomes.fold(
      0,
      (sum, item) => sum + item.amount,
    );
  }

  double get totalExpense {
    return expenses.fold(
      0,
      (sum, item) => sum + item.amount,
    );
  }

  double get balance {
    return totalIncome - totalExpense;
  }

  void addIncome() {
    final amount = double.tryParse(
      incomeController.text.trim(),
    );

    if (amount == null || amount <= 0) {
      showMessage(
        "Enter a valid income amount.",
      );
      return;
    }

    setState(() {
      incomes.add(
        Income(amount: amount),
      );

      incomeController.clear();
    });
  }

  void addExpense() {
    final title =
        titleController.text.trim();

    final amount = double.tryParse(
      expenseController.text.trim(),
    );

    if (title.isEmpty) {
      showMessage(
        "Please enter expense title.",
      );
      return;
    }

    if (amount == null || amount <= 0) {
      showMessage(
        "Enter a valid expense amount.",
      );
      return;
    }

    if (amount > balance) {
      showMessage(
        "Insufficient balance!",
      );
      return;
    }

    setState(() {
      expenses.add(
        Expense(
          title: title,
          amount: amount,
          category: selectedCategory,
        ),
      );

      titleController.clear();
      expenseController.clear();
    });
  }


  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  void dispose() {
    incomeController.dispose();
    titleController.dispose();
    expenseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              SummaryCard(
                totalIncome: totalIncome,
                totalExpense: totalExpense,
                balance: balance,
              ),

              const SizedBox(height: 20),

              IncomeForm(
                controller: incomeController,
                onAdd: addIncome,
              ),

              const SizedBox(height: 20),

              ExpenseForm(
                titleController: titleController,
                amountController: expenseController,
                selectedCategory:
                    selectedCategory,
                onCategoryChanged:
                    (category) {
                  setState(() {
                    if (category != null) {
                      selectedCategory =
                          category;
                    }
                  });
                },
                onAdd: balance <= 0 ? null : addExpense,
              ),

              const SizedBox(height: 20),

                            Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Expense History",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),

              const SizedBox(height: 12),

              if (expenses.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 40,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.receipt_long,
                        size: 60,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "No expenses added yet.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(),
                  itemCount: expenses.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    return ExpenseTile(
                      expense: expenses[index],
                    );
                  },
                ),

              const SizedBox(height: 24),

              CategorySummary(
                expenses: expenses,
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}