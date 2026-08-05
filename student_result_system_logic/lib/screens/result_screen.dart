import 'package:flutter/material.dart';
import '../models/student_result.dart';
import '../widgets/marks_field.dart';
import '../widgets/result_card.dart';

const subjects = ["English", "Mathematics", "Science", "Computer", "Social"];

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final TextEditingController nameController = TextEditingController();

  final List<TextEditingController> markControllers = List.generate(
    5,
    (_) => TextEditingController(),
  );

  StudentResult? result;

  final List<StudentResult> history = [];

  final TextEditingController searchController = TextEditingController();

  String search = "";

  void calculateResult() {
    final name = nameController.text.trim();

    if (name.isEmpty) {
      showMessage("Please enter student name.");
      return;
    }

    List<int> marks = [];

    for (int i = 0; i < markControllers.length; i++) {
      final value = int.tryParse(markControllers[i].text);

      if (value == null) {
        showMessage("Please enter valid marks for Subject ${i + 1}.");
        return;
      }

      if (value < 0 || value > 100) {
        showMessage("Marks must be between 0 and 100.");
        return;
      }

      marks.add(value);
    }

    setState(() {
      result = StudentResult(name: name, marks: marks);

      final index = history.indexWhere(
        (student) => student.name.toLowerCase() == name.toLowerCase(),
      );

      if (index != -1) {
        history[index] = result!;
      } else {
        history.add(result!);
      }
    });
  }

  void clearFields() {
    nameController.clear();

    for (final controller in markControllers) {
      controller.clear();
    }

    setState(() {
      result = null;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void showStudentDetails(StudentResult student) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(student.name),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < subjects.length; i++)
                  ListTile(
                    dense: true,
                    title: Text(subjects[i]),
                    trailing: Text(
                      "${student.marks[i]}",
                      style: TextStyle(
                        color: student.marks[i] < 32
                            ? Colors.red
                            : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                const Divider(),

                ListTile(
                  dense: true,
                  title: const Text("Total"),
                  trailing: Text("${student.total}"),
                ),

                ListTile(
                  dense: true,
                  title: const Text("Percentage"),
                  trailing: Text("${student.percentage.toStringAsFixed(2)}%"),
                ),

                ListTile(
                  dense: true,
                  title: const Text("Division"),
                  trailing: Text(student.division),
                ),

                ListTile(
                  dense: true,
                  title: const Text("Result"),
                  trailing: Text(
                    student.isPass ? "PASS" : "FAIL",
                    style: TextStyle(
                      color: student.isPass ? Colors.green : Colors.red,
                    ),
                  ),
                ),

                if (!student.isPass) ...[
                  const Divider(),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Failed Subjects",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(height: 10),

                  ...student.failedSubjects.map(
                    (subject) => ListTile(
                      dense: true,
                      leading: const Icon(Icons.cancel, color: Colors.red),
                      title: Text(subject["subject"]),
                      trailing: Text("${subject["marks"]}"),
                    ),
                  ),
                ],
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    nameController.dispose();

    for (final controller in markControllers) {
      controller.dispose();
    }

    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Result System"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Student Name",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              for (int i = 0; i < 5; i++)
                MarksField(label: subjects[i], controller: markControllers[i]),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: calculateResult,
                      child: const Text("Calculate Result"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: OutlinedButton(
                      onPressed: clearFields,
                      child: const Text("Clear"),
                    ),
                  ),
                ],
              ),

              if (history.isNotEmpty) ...[
                const SizedBox(height: 20),

                TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    labelText: "Search Student",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      search = value.toLowerCase();
                    });
                  },
                ),

                const SizedBox(height: 20),
              ],

              const SizedBox(height: 20),

              if (result != null)
                ResultCard(result: result!)
              else
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 40,
                      horizontal: 16,
                    ),
                    child: Column(
                      children: const [
                        Icon(Icons.assignment, size: 60, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          "Enter student details and press\nCalculate Result",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 30),

              if (history.isNotEmpty) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Result History",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),

                const SizedBox(height: 12),

                ...history
                    .where(
                      (student) => student.name.toLowerCase().contains(search),
                    )
                    .map(
                      (student) => Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(student.name[0].toUpperCase()),
                          ),
                          title: Text(student.name),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Percentage: ${student.percentage.toStringAsFixed(2)}%",
                              ),
                              Text("Division: ${student.division}"),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.visibility),
                                onPressed: () {
                                  showStudentDetails(student);
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    history.remove(student);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
              ] else
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    "No student results yet.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
