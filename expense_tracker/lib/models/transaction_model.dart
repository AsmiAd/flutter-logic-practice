enum TransactionType { income, expense }

class TransactionModel {
  final String title;
  final double amount;
  final String category;
  final TransactionType type;
  final DateTime createdAt;

  TransactionModel({
    required this.title,
    required this.amount,
    required this.category,
    required this.type,
    required this.createdAt,
  });
}
