import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bri/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MBankingApp());

    // Wait for the splash screen to finish
    await tester.pumpAndSettle(const Duration(seconds: 4));

    // Verify that the login screen is showing via a known text
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
