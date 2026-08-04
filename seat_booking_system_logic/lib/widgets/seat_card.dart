import 'package:flutter/material.dart';
import '../models/seat.dart';

class SeatCard extends StatelessWidget {
  final Seat seat;
  final VoidCallback onTap;

  const SeatCard({super.key, required this.seat, required this.onTap});

  Color get seatColor {
    if (seat.isBooked) {
      return Colors.red.shade700;
    }

    if (seat.isSelected) {
      return Colors.blue;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: seat.isBooked ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: seatColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: seatColor.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.event_seat, color: Colors.white, size: 28),
                  const SizedBox(height: 4),
                  Text(
                    seat.seatNumber,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 2),

                  if (!seat.isBooked) ...[
                    const SizedBox(height: 2),
                    Text(
                      seat.isSelected ? "Selected" : "Available",
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ],
              ),
            ),

            if (seat.isBooked)
              const Positioned(
                top: 4,
                right: 4,
                child: Icon(Icons.lock, color: Colors.white, size: 16),
              ),

            if (seat.isSelected)
              const Positioned(
                top: 4,
                right: 4,
                child: Icon(Icons.check_circle, color: Colors.white, size: 16),
              ),
          ],
        ),
      ),
    );
  }
}
