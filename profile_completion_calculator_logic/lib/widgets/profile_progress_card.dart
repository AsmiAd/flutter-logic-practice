import 'package:flutter/material.dart';

class ProfileProgressCard extends StatelessWidget {
  final int completedFields;
  final int totalFields;
  final double percentage;

  const ProfileProgressCard({
    super.key,
    required this.completedFields,
    required this.totalFields,
    required this.percentage,
  });

  Color get progressColor {
    if (percentage == 100) {
      return Colors.green;
    }

    if (percentage >= 50) {
      return Colors.orange;
    }

    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Profile Completion",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: percentage / 100,
              minHeight: 10,
              color: progressColor,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 15),
            Text(
              "${percentage.toStringAsFixed(0)}%",
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              percentage == 100
                  ? "Profile Completed"
                  : percentage >= 80
                  ? "Almost Done!"
                  : percentage >= 40
                  ? "Keep Going!"
                  : "Complete your profile",
              style: TextStyle(
                color: progressColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text("$completedFields of $totalFields fields completed"),
          ],
        ),
      ),
    );
  }
}
