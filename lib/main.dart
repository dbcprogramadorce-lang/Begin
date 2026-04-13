import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'screens/booking_page.dart';
import 'screens/my_bookings_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AreninhaApp());
}

class AreninhaApp extends StatelessWidget {
  const AreninhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Areninha',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/booking': (context) => const BookingPage(),
        '/my-bookings': (context) => const MyBookingsPage(),
      },
    );
  }
}
