import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:arena_booking/main.dart';
import 'package:arena_booking/services/mock_data_service.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => MockDataService(),
        child: const ArenaBookingApp(),
      ),
    );

    // Verify that the welcome text is present.
    expect(find.textContaining('Welcome to'), findsOneWidget);
    expect(find.text('Send OTP'), findsOneWidget);
  });
}
