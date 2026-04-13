import 'arena.dart';

class Booking {
  final String id;
  final Arena arena;
  final DateTime date;
  final String timeSlot;
  final double totalPrice;

  Booking({
    required this.id,
    required this.arena,
    required this.date,
    required this.timeSlot,
    required this.totalPrice,
  });
}
