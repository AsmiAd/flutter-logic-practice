import 'package:course_enrollment_system_logic/screens/course_enrollment_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Enrollment',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const CourseEnrollmentScreen(),
    );
  }
}
