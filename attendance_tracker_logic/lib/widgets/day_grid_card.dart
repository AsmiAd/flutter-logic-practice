import 'package:flutter/material.dart';
import '../models/attendance_day.dart';

class DayGridItem extends StatelessWidget {
  final AttendanceDay attendanceDay;
  final VoidCallback onTap;

  const DayGridItem({
    super.key,
    required this.attendanceDay,
    required this.onTap,
  });

  Color get borderColor {
    switch (attendanceDay.status) {
      case AttendanceStatus.present:
        return Colors.green;
      case AttendanceStatus.absent:
        return Colors.red;
      case AttendanceStatus.notMarked:
        return Colors.grey;
    }
  }

  Color get backgroundColor {
    switch (attendanceDay.status) {
      case AttendanceStatus.present:
        return Colors.green.shade50;
      case AttendanceStatus.absent:
        return Colors.red.shade50;
      case AttendanceStatus.notMarked:
        return Colors.grey.shade100;
    }
  }

  IconData get icon {
    switch (attendanceDay.status) {
      case AttendanceStatus.present:
        return Icons.check_circle;
      case AttendanceStatus.absent:
        return Icons.cancel;
      case AttendanceStatus.notMarked:
        return Icons.radio_button_unchecked;
    }
  }

  String get statusText {
    switch (attendanceDay.status) {
      case AttendanceStatus.present:
        return "P";
      case AttendanceStatus.absent:
        return "A";
      case AttendanceStatus.notMarked:
        return "-";
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 2),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Day ${attendanceDay.day}",
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
            ),

            Icon(icon, color: borderColor, size: 28),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: borderColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                statusText,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
