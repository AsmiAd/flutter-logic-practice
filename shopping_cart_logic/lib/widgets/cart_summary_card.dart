import 'package:flutter/material.dart';

class CartSummaryCard extends StatelessWidget {
  final int totalItems;
  final double subtotal;
  final double discount;
  final double finalAmount;

  const CartSummaryCard({
    super.key,
    required this.totalItems,
    required this.subtotal,
    required this.discount,
    required this.finalAmount,
  });

  Widget buildRow(
    String title,
    String value, {
    bool bold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),

          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Cart Summary",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              buildRow("Total Items", totalItems.toString()),

              buildRow("Subtotal", "Rs. ${subtotal.toStringAsFixed(2)}"),

              buildRow(
                "Discount",
                "Rs. ${discount.toStringAsFixed(2)}",
                color: discount > 0 ? Colors.green : Colors.grey,
              ),

              const Divider(),

              buildRow(
                "Final Amount",
                "Rs. ${finalAmount.toStringAsFixed(2)}",
                bold: true,
              ),

              if (discount > 0) ...[
                const SizedBox(height: 10),
                const Chip(
                  avatar: Icon(Icons.local_offer, size: 18),
                  label: Text("10% Discount Applied 🎉"),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
