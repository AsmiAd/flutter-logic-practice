import 'package:flutter/material.dart';
import '../models/age_result.dart';

class AgeResultCard extends StatelessWidget {
  final AgeResult result;

  const AgeResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.cake, color: Colors.pink, size: 60),

            const SizedBox(height: 15),

            const Text(
              "Calculated Age",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const Divider(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _AgeBox(
                  value: result.years,
                  label: "Years",
                  color: Colors.blue,
                ),

                _AgeBox(
                  value: result.months,
                  label: "Months",
                  color: Colors.orange,
                ),

                _AgeBox(value: result.days, label: "Days", color: Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AgeBox extends StatelessWidget {
  final int value;
  final String label;
  final Color color;

  const _AgeBox({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 6),

          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
