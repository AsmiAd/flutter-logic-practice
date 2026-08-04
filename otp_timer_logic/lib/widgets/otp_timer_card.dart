import 'package:flutter/material.dart';

class OtpTimerCard extends StatelessWidget {
  final int secondsRemaining;

  const OtpTimerCard({super.key, required this.secondsRemaining});

  String get formattedTime {
    final minutes = (secondsRemaining ~/ 60).toString().padLeft(2, '0');

    final seconds = (secondsRemaining % 60).toString().padLeft(2, '0');

    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          children: [
            const Icon(Icons.timer_outlined, size: 40, color: Colors.blue),

            const SizedBox(height: 10),

            const Text("Time Remaining", style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 8),

            Text(
              formattedTime,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
