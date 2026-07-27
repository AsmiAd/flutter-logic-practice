import 'package:attendance_tracker/models/attendence_model.dart';
import 'package:flutter/material.dart';

class AttendanceProvider extends ChangeNotifier {
  final List<AttendanceRecord> records = [];

  void markAttendance(DateTime date, bool isPresent) {
    final existingIndex = records.indexWhere(
      (record) =>
          record.date.year == date.year &&
          record.date.month == date.month &&
          record.date.day == date.day,
    );

    if (existingIndex != -1) {
      records[existingIndex] = AttendanceRecord(
        date: date,
        isPresent: isPresent,
      );
    } else {
      records.add(AttendanceRecord(date: date, isPresent: isPresent));
    }

    notifyListeners();
  }

  int get presentDays => records.where((e) => e.isPresent).length;

  int get absentDays => records.where((e) => !e.isPresent).length;

  int get totalDays => records.length;

  double get attendancePercentage {
    if (totalDays == 0) return 0;
    return (presentDays / totalDays) * 100;
  }

  bool get isEligible => attendancePercentage >= 75;
}
