class StudentResult {
  final String name;
  final List<int> marks;

  static const List<String> subjects = [
    "English",
    "Mathematics",
    "Science",
    "Computer",
    "Social",
  ];

  StudentResult({required this.name, required this.marks});

  int get total => marks.fold(0, (sum, item) => sum + item);

  double get percentage => (total / 500) * 100;

  bool get isPass => marks.every((mark) => mark >= 32);

  String get division {
    if (!isPass) return "Fail";
    if (percentage >= 80) return "Distinction";
    if (percentage >= 60) return "First";
    if (percentage >= 45) return "Second";
    if (percentage >= 32) return "Third";
    return "Fail";
  }

  List<Map<String, dynamic>> get failedSubjects {
    List<Map<String, dynamic>> failed = [];

    for (int i = 0; i < marks.length; i++) {
      if (marks[i] < 32) {
        failed.add({"subject": subjects[i], "marks": marks[i]});
      }
    }

    return failed;
  }
}
