import 'package:flutter/material.dart';
import 'package:seat_booking_system_logic/screens/seat_booking_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Seat Booking System',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const SeatBookingScreen(),
    );
  }
}
