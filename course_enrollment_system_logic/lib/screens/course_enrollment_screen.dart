import 'package:flutter/material.dart';
import '../models/course.dart';
import '../widgets/course_card.dart';

class CourseEnrollmentScreen extends StatefulWidget {
  const CourseEnrollmentScreen({super.key});

  @override
  State<CourseEnrollmentScreen> createState() => _CourseEnrollmentScreenState();
}

class _CourseEnrollmentScreenState extends State<CourseEnrollmentScreen> {
  final List<Course> courses = [
    Course(id: 1, name: "Flutter Development", level: "Beginner"),
    Course(id: 2, name: "UI/UX Design", level: "Beginner"),
    Course(id: 3, name: "Java Programming", level: "Intermediate"),
    Course(id: 4, name: "Python Basics", level: "Beginner"),
    Course(id: 5, name: "Database Management", level: "Intermediate"),
    Course(id: 6, name: "Data Structures", level: "Advanced"),
    Course(id: 7, name: "Web Development", level: "Intermediate"),
    Course(id: 8, name: "Mobile App Testing", level: "Advanced"),
  ];

  final TextEditingController searchController = TextEditingController();

  String search = "";

  String selectedLevel = "All";

  int get enrolledCount => courses.where((course) => course.isEnrolled).length;

  int get remainingSlots => 3 - enrolledCount;

  List<Course> get filteredCourses {
    List<Course> list = List.from(courses);

    if (search.isNotEmpty) {
      list = list.where((course) {
        return course.name.toLowerCase().contains(search.toLowerCase());
      }).toList();
    }

    if (selectedLevel != "All") {
      list = list.where((course) {
        return course.level == selectedLevel;
      }).toList();
    }

    return list;
  }

  void enrollCourse(Course course) {
    if (course.isEnrolled) {
      showMessage("You are already enrolled in this course.");
      return;
    }

    if (enrolledCount >= 3) {
      showMessage("You can enroll in a maximum of 3 courses.");
      return;
    }

    setState(() {
      course.isEnrolled = true;
    });

    showMessage("Successfully enrolled in ${course.name}");
  }

  void unenrollCourse(Course course) {
    setState(() {
      course.isEnrolled = false;
    });

    showMessage("Removed from ${course.name}");
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Course Enrollment"), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Icon(Icons.school, color: Colors.blue),
                          const SizedBox(height: 8),
                          Text(
                            "$enrolledCount / 3",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text("Enrolled"),
                        ],
                      ),
                      Column(
                        children: [
                          const Icon(
                            Icons.event_available,
                            color: Colors.green,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            remainingSlots.toString(),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text("Slots Left"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search Courses",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    search = value;
                  });
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: selectedLevel,
                decoration: InputDecoration(
                  labelText: "Filter Level",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: const [
                  DropdownMenuItem(value: "All", child: Text("All")),
                  DropdownMenuItem(value: "Beginner", child: Text("Beginner")),
                  DropdownMenuItem(
                    value: "Intermediate",
                    child: Text("Intermediate"),
                  ),
                  DropdownMenuItem(value: "Advanced", child: Text("Advanced")),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedLevel = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "My Courses",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),

              const SizedBox(height: 8),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "$enrolledCount course(s) enrolled",
                  style: const TextStyle(color: Colors.grey),
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: filteredCourses.length,
                  itemBuilder: (context, index) {
                    return CourseCard(
                      course: filteredCourses[index],
                      onEnroll: () => enrollCourse(filteredCourses[index]),
                      onUnenroll: () => unenrollCourse(filteredCourses[index]),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              if (enrolledCount == 0)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text("No courses enrolled yet."),
                  ),
                )
              else
                ...courses
                    .where((course) => course.isEnrolled)
                    .map(
                      (course) => Card(
                        child: ListTile(
                          leading: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                          title: Text(course.name),
                          subtitle: Text(course.level),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
