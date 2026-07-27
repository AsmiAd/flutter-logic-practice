import 'package:flutter/material.dart';
import '../models/age_result.dart';
import '../widgets/age_result_card.dart';

class AgeCalculatorScreen extends StatefulWidget {
  const AgeCalculatorScreen({super.key});

  @override
  State<AgeCalculatorScreen> createState() => _AgeCalculatorScreenState();
}

class _AgeCalculatorScreenState extends State<AgeCalculatorScreen> {
  DateTime? selectedDate;

  AgeResult? ageResult;

  final DateTime today = DateTime.now();

  Future<void> pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
        ageResult = null;
      });
    }
  }

  void calculateAge() {
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select Date of Birth.")),
      );
      return;
    }

    DateTime birth = selectedDate!;
    DateTime current = DateTime.now();

    int years = current.year - birth.year;
    int months = current.month - birth.month;
    int days = current.day - birth.day;

    if (days < 0) {
      final previousMonth = DateTime(current.year, current.month, 0);

      days += previousMonth.day;
      months--;
    }

    if (months < 0) {
      months += 12;
      years--;
    }

    setState(() {
      ageResult = AgeResult(years: years, months: months, days: days);
    });
  }

  void clearData() {
    setState(() {
      selectedDate = null;
      ageResult = null;
    });
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Age Calculator"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.today),
                  title: const Text("Today's Date"),
                  subtitle: Text(formatDate(today)),
                ),
              ),

              const SizedBox(height: 20),

              InkWell(
                onTap: pickDate,
                borderRadius: BorderRadius.circular(12),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: "Date of Birth",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.calendar_today),
                  ),
                  child: Text(
                    selectedDate == null
                        ? "Select Date of Birth"
                        : formatDate(selectedDate!),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: calculateAge,
                      child: const Text("Calculate Age"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: OutlinedButton(
                      onPressed: clearData,
                      child: const Text("Clear"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              if (ageResult != null) AgeResultCard(result: ageResult!),
            ],
          ),
        ),
      ),
    );
  }
}
