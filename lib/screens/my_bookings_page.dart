import 'package:flutter/material.dart';
import '../services/data_service.dart';
import '../theme/app_theme.dart';
import '../widgets/booking_card.dart';
import '../widgets/bottom_nav_bar.dart';

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  final int _currentIndex = 1;

  void _onNavTap(int index) {
    if (index == 0) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookings = DataService.getBookings();
    final upcoming = bookings.where((b) => !b.isPast).toList();
    final past = bookings.where((b) => b.isPast).toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Icon(Icons.location_on, color: Color(0xFF176A21)),
            SizedBox(width: 8),
            Text(
              'Areninha',
              style: TextStyle(
                fontFamily: 'Lexend',
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: AppColors.primary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: AppColors.primary),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Minhas Reservas',
                  style: TextStyle(
                    fontFamily: 'Lexend',
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: AppColors.onSurface,
                  ),
                ),
                const Text(
                  'Gerencie seus próximos jogos e veja seu histórico.',
                  style: TextStyle(fontSize: 18, color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: 32),
                // Upcoming Section
                Row(
                  children: [
                    Container(width: 8, height: 32, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4))),
                    const SizedBox(width: 12),
                    const Text(
                      'PRÓXIMAS PARTIDAS',
                      style: TextStyle(fontFamily: 'Lexend', fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ...upcoming.map((b) => BookingCard(booking: b)),
                const SizedBox(height: 48),
                // Past Section
                Row(
                  children: [
                    Container(width: 8, height: 32, decoration: BoxDecoration(color: const Color(0xFFBCBCBC), borderRadius: BorderRadius.circular(4))),
                    const SizedBox(width: 12),
                    const Text(
                      'HISTÓRICO',
                      style: TextStyle(fontFamily: 'Lexend', fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant, letterSpacing: 1),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ...past.map((b) => BookingCard(booking: b)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
