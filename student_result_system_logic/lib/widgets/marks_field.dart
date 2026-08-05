import 'package:flutter/material.dart';

class MarksField extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const MarksField({super.key, required this.label, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: "Enter marks",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          prefixIcon: const Icon(Icons.school),
        ),
      ),
    );
  }
}
