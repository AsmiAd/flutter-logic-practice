class Seat {
  final int id;
  final String seatNumber;

  bool isBooked;
  bool isSelected;

  Seat({
    required this.id,
    required this.seatNumber,
    this.isBooked = false,
    this.isSelected = false,
  });
}
