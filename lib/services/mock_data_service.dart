import 'package:flutter/foundation.dart';
import '../models/arena.dart';
import '../models/booking.dart';

class MockDataService with ChangeNotifier {
  final List<Arena> _arenas = [
    Arena(
      id: '1',
      name: 'Grand Stadium',
      imageUrl: 'https://images.unsplash.com/photo-1574629810360-7efbbe195018?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
      rating: 4.8,
      location: 'Downtown, Cityville',
      pricePerHour: 50.0,
      availableSports: ['Football', 'Cricket'],
    ),
    Arena(
      id: '2',
      name: 'Olympic Arena',
      imageUrl: 'https://images.unsplash.com/photo-1521537634581-0dced2fee2ef?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
      rating: 4.5,
      location: 'North Suburb',
      pricePerHour: 40.0,
      availableSports: ['Tennis', 'Badminton'],
    ),
    Arena(
      id: '3',
      name: 'City Sports Hub',
      imageUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
      rating: 4.2,
      location: 'East Side',
      pricePerHour: 35.0,
      availableSports: ['Basketball', 'Volleyball'],
    ),
  ];

  final List<Booking> _bookings = [];

  List<Arena> get arenas => _arenas;
  List<Booking> get bookings => _bookings;

  void addBooking(Booking booking) {
    _bookings.add(booking);
    notifyListeners();
  }
}
