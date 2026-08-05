import 'package:flutter/material.dart';
import '../models/student_result.dart';

class ResultCard extends StatelessWidget {
  final StudentResult result;

  const ResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final Color statusColor = result.isPass ? Colors.green : Colors.red;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(top: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildRow("Name", result.name),
            const Divider(),

            buildRow("Total", "${result.total} / 500"),
            const Divider(),

            buildRow("Percentage", "${result.percentage.toStringAsFixed(2)} %"),
            const Divider(),

            buildRow("Division", result.division),
            const Divider(),

            buildRow(
              "Result",
              result.isPass ? "PASS" : "FAIL",
              valueColor: statusColor,
            ),
            if (!result.isPass) ...[
              const Divider(),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Failed Subjects",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 8),

              ...result.failedSubjects.map(
                (subject) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(subject["subject"]),
                      Text(
                        "${subject["marks"]}",
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildRow(String title, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(
          value,
          style: TextStyle(color: valueColor, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
