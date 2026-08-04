class Order {
  final int id;
  final String customerName;
  final String productName;
  final double amount;
  final String status;

  Order({
    required this.id,
    required this.customerName,
    required this.productName,
    required this.amount,
    required this.status,
  });
}
