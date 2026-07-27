import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../providers/attendance_provider.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AttendanceProvider>(context);
    final today = DateFormat('EEEE, dd MMM yyyy').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Tracker"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              color: Colors.indigo.shade50,
              child: const ListTile(
                leading: CircleAvatar(child: Icon(Icons.person)),
                title: Text("Student Dashboard"),
                subtitle: Text("Attendance Tracker"),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text(today),
                subtitle: const Text('Current Date'),
              ),
            ),

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: CircularPercentIndicator(
                  radius: 80,
                  lineWidth: 12,
                  animation: true,
                  percent: (provider.attendancePercentage / 100).clamp(
                    0.0,
                    1.0,
                  ),
                  center: Text(
                    "${provider.attendancePercentage.toStringAsFixed(1)}%",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  progressColor: Colors.green,
                  backgroundColor: Colors.grey.shade300,
                  footer: const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text("Attendance Percentage"),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: statCard(
                    title: "Total",
                    value: provider.totalDays.toString(),
                    color: Colors.blue,
                    icon: Icons.class_,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: statCard(
                    title: "Present",
                    value: provider.presentDays.toString(),
                    color: Colors.green,
                    icon: Icons.check_circle,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: statCard(
                    title: "Absent",
                    value: provider.absentDays.toString(),
                    color: Colors.red,
                    icon: Icons.cancel,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              color: provider.isEligible
                  ? Colors.green.shade50
                  : Colors.red.shade50,
              child: ListTile(
                leading: Icon(
                  provider.isEligible ? Icons.verified : Icons.warning,
                  color: provider.isEligible ? Colors.green : Colors.red,
                ),
                title: Text(
                  provider.isEligible ? "Eligible for Exam" : "Not Eligible",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 10),

            if (!provider.isEligible && provider.totalDays > 0)
              Container(
                margin: const EdgeInsets.only(top: 15),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning),
                    SizedBox(width: 10),
                    Expanded(child: Text("Warning: Attendance below 75%")),
                  ],
                ),
              ),

            const SizedBox(height: 30),
            Divider(),
            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.history),
                    SizedBox(width: 8),
                    Text(
                      "Attendance History",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),

            provider.records.isEmpty
                ? const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(Icons.history, size: 50, color: Colors.grey),
                          SizedBox(height: 10),
                          Text("No attendance records yet"),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.records.length,
                    itemBuilder: (context, index) {
                      final record = provider.records.reversed.toList()[index];

                      return Card(
                        child: ListTile(
                          leading: Icon(
                            record.isPresent
                                ? Icons.check_circle
                                : Icons.cancel,
                            color: record.isPresent ? Colors.green : Colors.red,
                          ),
                          title: Text(
                            DateFormat('dd MMM yyyy').format(record.date),
                          ),
                          subtitle: Text(
                            record.isPresent
                                ? "Marked Present"
                                : "Marked Absent",
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: record.isPresent
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              record.isPresent ? "Present" : "Absent",
                              style: TextStyle(
                                color: record.isPresent
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    onPressed: () async {
                      final selectedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2025),
                        lastDate: DateTime(2030),
                      );

                      if (selectedDate != null) {
                        provider.markAttendance(selectedDate, true);
                      }
                    },
                    icon: const Icon(Icons.check),
                    label: const Text("Present"),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    onPressed: () async {
                      final selectedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2025),
                        lastDate: DateTime(2030),
                      );

                      if (selectedDate != null) {
                        provider.markAttendance(selectedDate, false);
                      }
                    },
                    icon: const Icon(Icons.close),
                    label: const Text("Absent"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget statCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 35),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
