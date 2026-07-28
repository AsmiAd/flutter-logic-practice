import 'package:attendance_tracker_logic/widgets/day_grid_card.dart';
import 'package:flutter/material.dart';
import '../models/attendance_day.dart';
import '../widgets/legend_card.dart';
import '../widgets/summary_card.dart';

class AttendanceTrackerScreen extends StatefulWidget {
  const AttendanceTrackerScreen({super.key});

  @override
  State<AttendanceTrackerScreen> createState() =>
      _AttendanceTrackerScreenState();
}

class _AttendanceTrackerScreenState extends State<AttendanceTrackerScreen> {
  List<AttendanceDay> attendance = [];

  int workingDays = 30;

  @override
  void initState() {
    super.initState();
    generateWorkingDays();
  }

  void generateWorkingDays() {
    attendance = List.generate(
      workingDays,
      (index) => AttendanceDay(day: index + 1),
    );
  }

  void toggleAttendance(int index) {
    setState(() {
      switch (attendance[index].status) {
        case AttendanceStatus.notMarked:
          attendance[index].status = AttendanceStatus.present;
          break;

        case AttendanceStatus.present:
          attendance[index].status = AttendanceStatus.absent;
          break;

        case AttendanceStatus.absent:
          attendance[index].status = AttendanceStatus.notMarked;
          break;
      }
    });
  }

  void increaseWorkingDays() {
    setState(() {
      workingDays++;
      attendance.add(AttendanceDay(day: workingDays));
    });
  }

  void decreaseWorkingDays() {
    if (workingDays == 30) return;

    setState(() {
      workingDays--;
      attendance.removeLast();
    });
  }

  int get totalWorkingDays => attendance.length;

  int get totalPresent =>
      attendance.where((e) => e.status == AttendanceStatus.present).length;

  int get totalAbsent =>
      attendance.where((e) => e.status == AttendanceStatus.absent).length;

  double get attendancePercentage => (totalPresent / totalWorkingDays) * 100;

  bool get isEligible => attendancePercentage >= 75;

  bool get showWarning => attendancePercentage < 75;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Tracker"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SummaryCard(
              totalWorkingDays: totalWorkingDays,
              totalPresent: totalPresent,
              totalAbsent: totalAbsent,
              percentage: attendancePercentage,
              eligible: isEligible,
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "Working Days",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton.filled(
                          onPressed: decreaseWorkingDays,
                          icon: const Icon(Icons.remove),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          "$workingDays",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 20),
                        IconButton.filled(
                          onPressed: increaseWorkingDays,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Minimum: 30 working days",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (showWarning)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.orange),
                    SizedBox(width: 10),
                    Expanded(child: Text("Warning: Attendance is below 75%")),
                  ],
                ),
              ),

            if (showWarning) const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Working Days",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "Tap any day to change its attendance",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: attendance.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: .9,
              ),
              itemBuilder: (context, index) {
                return DayGridItem(
                  attendanceDay: attendance[index],
                  onTap: () => toggleAttendance(index),
                );
              },
            ),

            const SizedBox(height: 20),

            const LegendCard(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
