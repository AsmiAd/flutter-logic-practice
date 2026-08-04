import 'package:flutter/material.dart';
import 'package:otp_timer_logic/screens/otp_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OTP Timer',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const OtpScreen(),
    );
  }
}
