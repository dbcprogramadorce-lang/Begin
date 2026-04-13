import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/mock_data_service.dart';
import '../widgets/arena_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arenas = Provider.of<MockDataService>(context).arenas;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Arenas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.book_online),
            onPressed: () => Navigator.pushNamed(context, '/my-bookings'),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: arenas.length,
        itemBuilder: (context, index) {
          final arena = arenas[index];
          return ArenaCard(
            arena: arena,
            onTap: () => Navigator.pushNamed(
              context,
              '/booking',
              arguments: arena,
            ),
          );
        },
      ),
    );
  }
}
