import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final double totalIncome;
  final double totalExpense;
  final double balance;

  const SummaryCard({
    super.key,
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
  });

  Widget buildItem({
    required IconData icon,
    required Color color,
    required String title,
    required double amount,
  }) {
    return  Card(
        elevation: 0,
        color: color.withOpacity(.1),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 12,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: color,
                size: 30,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Rs. ${amount.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "Expense Summary",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: buildItem(
                    icon: Icons.arrow_downward,
                    color: Colors.green,
                    title: "Income",
                    amount: totalIncome,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: buildItem(
                    icon: Icons.arrow_upward,
                    color: Colors.red,
                    title: "Expense",
                    amount: totalExpense,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            buildItem(
              icon: Icons.account_balance_wallet,
              color: Colors.blue,
              title: "Balance",
              amount: balance,
            ),
          ],
        ),
      ),
    );
  }
}