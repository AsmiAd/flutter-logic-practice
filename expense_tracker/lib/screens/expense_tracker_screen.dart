import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

class ExpenseTrackerScreen extends StatelessWidget {
  const ExpenseTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker"), centerTitle: true),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const AddTransactionSheet(),
          );
        },
        label: const Text("Add"),
        icon: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                SummaryCard(
                  title: "Income",
                  amount: "Rs ${provider.totalIncome.toStringAsFixed(0)}",
                  icon: Icons.savings,
                ),
                SummaryCard(
                  title: "Expense",
                  amount: "Rs ${provider.totalExpense.toStringAsFixed(0)}",
                  icon: Icons.money_off,
                ),
              ],
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text("Current Balance"),
                    const SizedBox(height: 8),
                    Text(
                      "Rs ${provider.balance.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Monthly Summary",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Income : Rs ${provider.totalIncome.toStringAsFixed(0)}",
                    ),
                    Text(
                      "Expense : Rs ${provider.totalExpense.toStringAsFixed(0)}",
                    ),
                    Text("Balance : Rs ${provider.balance.toStringAsFixed(0)}"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Expense Categories",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    ...provider.expenseByCategory.entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(e.key),
                            Text("Rs ${e.value.toStringAsFixed(0)}"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Transactions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            if (provider.transactions.isEmpty)
              const Padding(
                padding: EdgeInsets.all(40),
                child: Text("No transactions yet"),
              ),

            ...provider.transactions.map(
              (e) => TransactionTile(transaction: e),
            ),
          ],
        ),
      ),
    );
  }
}
