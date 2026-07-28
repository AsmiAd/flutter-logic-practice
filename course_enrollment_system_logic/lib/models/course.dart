class Course {
  final int id;
  final String name;
  final String level;

  bool isEnrolled;

  Course({
    required this.id,
    required this.name,
    required this.level,
    this.isEnrolled = false,
  });
}
