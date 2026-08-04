import 'package:flutter/material.dart';

class StatusDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const StatusDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: "Filter by Status",
        prefixIcon: const Icon(Icons.filter_alt),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: const [
        DropdownMenuItem(value: "All", child: Text("All Orders")),
        DropdownMenuItem(value: "Pending", child: Text("Pending")),
        DropdownMenuItem(value: "Confirmed", child: Text("Confirmed")),
        DropdownMenuItem(value: "Shipped", child: Text("Shipped")),
        DropdownMenuItem(
          value: "Out for Delivery",
          child: Text("Out for Delivery"),
        ),
        DropdownMenuItem(value: "Delivered", child: Text("Delivered")),
      ],
      onChanged: onChanged,
    );
  }
}
