import 'package:flutter/material.dart';
import '../models/seat.dart';
import '../widgets/seat_card.dart';

class SeatBookingScreen extends StatefulWidget {
  const SeatBookingScreen({super.key});

  @override
  State<SeatBookingScreen> createState() => _SeatBookingScreenState();
}

class _SeatBookingScreenState extends State<SeatBookingScreen> {
  static const double seatPrice = 500;

  final List<Seat> seats = List.generate(30, (index) {
    final row = String.fromCharCode(65 + (index ~/ 5));
    final column = (index % 5) + 1;

    return Seat(
      id: index + 1,
      seatNumber: "$row$column",
      isBooked: [2, 6, 11, 18, 23].contains(index),
    );
  });

  int get selectedCount => seats.where((seat) => seat.isSelected).length;

  int get bookedCount => seats.where((seat) => seat.isBooked).length;

  int get availableSeats => seats.length - bookedCount;

  double get totalAmount => selectedCount * seatPrice;

  List<String> get selectedSeatNumbers {
    return seats
        .where((seat) => seat.isSelected)
        .map((seat) => seat.seatNumber)
        .toList();
  }

  void selectSeat(Seat seat) {
    if (seat.isBooked) {
      showMessage("This seat is already booked.");
      return;
    }

    if (!seat.isSelected && selectedCount >= 5) {
      showMessage("You can select a maximum of 5 seats.");
      return;
    }

    setState(() {
      seat.isSelected = !seat.isSelected;
    });
  }

  void bookSeats() {
    if (selectedCount == 0) {
      showMessage("Please select at least one seat.");
      return;
    }

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Confirm Booking"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Seats: ${selectedSeatNumbers.join(", ")}"),
              const SizedBox(height: 8),
              Text("Total Seats: $selectedCount"),
              const SizedBox(height: 8),
              Text("Amount: Rs.${totalAmount.toInt()}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                final bookedSeats = selectedCount;

                setState(() {
                  for (final seat in seats) {
                    if (seat.isSelected) {
                      seat.isBooked = true;
                      seat.isSelected = false;
                    }
                  }
                });

                Navigator.pop(context);

                showMessage("$bookedSeats seat(s) booked successfully.");
              },
              child: const Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

  void clearSelection() {
    setState(() {
      for (final seat in seats) {
        seat.isSelected = false;
      }
    });
  }

  void resetBooking() {
    setState(() {
      for (final seat in seats) {
        if (!seat.isBooked) {
          seat.isSelected = false;
        }
      }
    });

    showMessage("Selection cleared.");
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Seat Booking System"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "Booking Summary",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Icon(Icons.event_seat, color: Colors.blue),
                            const SizedBox(height: 5),
                            Text(
                              "$selectedCount / 5",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                            const Text("Selected"),
                          ],
                        ),

                        Column(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.green),
                            const SizedBox(height: 5),
                            Text(
                              availableSeats.toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                            const Text("Available"),
                          ],
                        ),

                        Column(
                          children: [
                            const Icon(
                              Icons.payments,
                              color: Colors.deepPurple,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              "Rs.${totalAmount.toInt()}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                            const Text("Amount"),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Booked Seats: $bookedCount / ${seats.length}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Divider(),

                    const SizedBox(height: 12),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Selected Seats",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        selectedSeatNumbers.isEmpty
                            ? "No seat selected"
                            : selectedSeatNumbers.join(", "),
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Text(
              selectedCount == 5
                  ? "Maximum seat selection reached."
                  : "You can select ${5 - selectedCount} more seat(s).",
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Row(
                  children: [
                    Icon(Icons.event_seat, color: Colors.green),
                    SizedBox(width: 5),
                    Text("Available"),
                  ],
                ),

                Row(
                  children: [
                    Icon(Icons.event_seat, color: Colors.blue),
                    SizedBox(width: 5),
                    Text("Selected"),
                  ],
                ),

                Row(
                  children: [
                    Icon(Icons.event_seat, color: Colors.red),
                    SizedBox(width: 5),
                    Text("Booked"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: seats.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return SeatCard(
                    seat: seats[index],
                    onTap: () => selectSeat(seats[index]),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: selectedCount == 0 ? null : resetBooking,
                    icon: const Icon(Icons.refresh),
                    label: const Text("Reset"),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: FilledButton(
                    onPressed: selectedCount == 0 ? null : bookSeats,
                    child: const Text("Book Seats"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
