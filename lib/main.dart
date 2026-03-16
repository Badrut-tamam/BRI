import 'package:flutter/material.dart';
import 'package:bri/theme.dart';
import 'package:bri/screens/splash_screen.dart';
import 'package:bri/screens/login_screen.dart';
import 'package:bri/screens/dashboard_screen.dart';
import 'package:bri/screens/transfer_screen.dart';
import 'package:bri/screens/bill_payment_screen.dart';
import 'package:bri/screens/topup_screen.dart';
import 'package:bri/screens/history_screen.dart';
import 'package:bri/screens/cards_screen.dart';
import 'package:bri/screens/profile_screen.dart';

void main() {
  runApp(const MBankingApp());
}

class MBankingApp extends StatelessWidget {
  const MBankingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'M-Banking',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/transfer': (context) => const TransferScreen(),
        '/payment': (context) => const BillPaymentScreen(),
        '/topup': (context) => const TopupScreen(),
        '/history': (context) => const HistoryScreen(),
        '/cards': (context) => const CardsScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
