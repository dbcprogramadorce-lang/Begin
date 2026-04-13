import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'services/mock_data_service.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/booking_screen.dart';
import 'screens/my_bookings_screen.dart';
import 'models/arena.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MockDataService(),
      child: const ArenaBookingApp(),
    ),
  );
}

class ArenaBookingApp extends StatelessWidget {
  const ArenaBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arena Booking',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(builder: (context) => const LoginScreen());
        }
        if (settings.name == '/home') {
          return MaterialPageRoute(builder: (context) => const HomeScreen());
        }
        if (settings.name == '/booking') {
          final arena = settings.arguments as Arena;
          return MaterialPageRoute(
            builder: (context) => BookingScreen(arena: arena),
          );
        }
        if (settings.name == '/my-bookings') {
          return MaterialPageRoute(builder: (context) => const MyBookingsScreen());
        }
        return null;
      },
    );
  }
}
