import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../widgets/otp_timer_card.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();

  Timer? timer;

  int secondsRemaining = 60;

  bool canResend = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();

    setState(() {
      secondsRemaining = 60;
      canResend = false;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        timer.cancel();

        setState(() {
          canResend = true;
        });
      }
    });
  }

  void resendOtp() {
    otpController.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("OTP Sent"),
        content: const Text("A new OTP has been sent successfully."),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              startTimer();
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void verifyOtp() {
    final otp = otpController.text.trim();

    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a valid 6-digit OTP")),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Success"),
        content: const Text("OTP Verified Successfully"),
        actions: [
          FilledButton(
            onPressed: () {
              otpController.clear();

              Navigator.pop(context);

              setState(() {});
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("OTP Timer Logic"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Icon(Icons.lock_outline, size: 80, color: Colors.blue),

              const SizedBox(height: 20),

              const Text(
                "OTP Verification",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                "Enter the 6-digit OTP sent to your phone.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  labelText: "Enter OTP",
                  prefixIcon: const Icon(Icons.password),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              OtpTimerCard(secondsRemaining: secondsRemaining),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: otpController.text.length == 6 && !canResend
                      ? verifyOtp
                      : null,
                  child: const Text("Verify OTP"),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: canResend ? resendOtp : null,
                  icon: const Icon(Icons.refresh),
                  label: Text(
                    canResend
                        ? "Resend OTP"
                        : "Resend in $secondsRemaining sec",
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                canResend
                    ? "OTP has expired. Please resend a new OTP."
                    : "Please wait until the timer finishes.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: canResend ? Colors.red : Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
