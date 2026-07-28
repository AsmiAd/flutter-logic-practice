import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final int totalWorkingDays;
  final int totalPresent;
  final int totalAbsent;
  final double percentage;
  final bool eligible;

  const SummaryCard({
    super.key,
    required this.totalWorkingDays,
    required this.totalPresent,
    required this.totalAbsent,
    required this.percentage,
    required this.eligible,
  });

  Widget buildTile(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        elevation: 0,
        color: color.withOpacity(.08),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 6),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(title),
            ],
          ),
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
              "Attendance Summary",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                buildTile(
                  "Working",
                  "$totalWorkingDays",
                  Icons.calendar_month,
                  Colors.blue,
                ),
                const SizedBox(width: 8),
                buildTile(
                  "Present",
                  "$totalPresent",
                  Icons.check_circle,
                  Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                buildTile("Absent", "$totalAbsent", Icons.cancel, Colors.red),
                const SizedBox(width: 8),
                buildTile(
                  "Attendance",
                  "${percentage.toStringAsFixed(1)}%",
                  Icons.percent,
                  Colors.orange,
                ),
              ],
            ),

            const Divider(height: 30),

            ListTile(
              leading: Icon(
                eligible ? Icons.verified : Icons.cancel,
                color: eligible ? Colors.green : Colors.red,
              ),
              title: const Text("Eligibility"),
              trailing: Chip(
                label: Text(eligible ? "Eligible" : "Not Eligible"),
                backgroundColor: eligible
                    ? Colors.green.shade100
                    : Colors.red.shade100,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
