enum AttendanceStatus { notMarked, present, absent }

class AttendanceDay {
  final int day;
  AttendanceStatus status;

  AttendanceDay({required this.day, this.status = AttendanceStatus.notMarked});

  AttendanceDay copy() {
    return AttendanceDay(day: day, status: status);
  }
}
