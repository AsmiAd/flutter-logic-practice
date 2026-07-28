import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<TransactionModel> _transactions = [];

  List<TransactionModel> get transactions => List.unmodifiable(_transactions);

  void addTransaction(TransactionModel transaction) {
    _transactions.insert(0, transaction);
    notifyListeners();
  }

  double get totalIncome {
    return _transactions
        .where((e) => e.type == TransactionType.income)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  double get totalExpense {
    return _transactions
        .where((e) => e.type == TransactionType.expense)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  double get balance => totalIncome - totalExpense;

  Map<String, double> get expenseByCategory {
    final Map<String, double> data = {};

    for (final item in _transactions) {
      if (item.type == TransactionType.expense) {
        data[item.category] = (data[item.category] ?? 0) + item.amount;
      }
    }

    return data;
  }
}
