import 'package:flutter/material.dart';
import 'package:bri/theme.dart';
import 'package:bri/screens/dashboard_screen.dart';
import 'package:bri/screens/profile_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/cards');
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, '/profile');
    }
  }

  void _showTransactionDetail(BuildContext context, String title, String amount, String date, String status) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              const Icon(Icons.check_circle, color: AppTheme.success, size: 64),
              const SizedBox(height: 16),
              Text(
                status,
                style: const TextStyle(
                  color: AppTheme.success,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 24),
              _buildDetailRow('To/From', title),
              const SizedBox(height: 12),
              _buildDetailRow('Date', date),
              const SizedBox(height: 12),
              _buildDetailRow('Reference No.', 'REF-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}'),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppTheme.textLight)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Filter by date...')),
              );
            },
          )
        ],
        automaticallyImplyLeading: false, // Since it's from bottom nav
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const Text(
            'This Month',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildTransactionItem(
            context,
            icon: Icons.coffee,
            title: 'Starbucks',
            date: 'Today, 09:41 AM',
            amount: '-\$5.50',
            isNegative: true,
          ),
          _buildTransactionItem(
            context,
            icon: Icons.south_west,
            title: 'Salary Transfer',
            date: 'Yesterday, 10:00 AM',
            amount: '+\$3,500.00',
            isNegative: false,
          ),
          _buildTransactionItem(
            context,
            icon: Icons.shopping_bag,
            title: 'Amazon',
            date: '15 Mar 2026, 14:20 PM',
            amount: '-\$120.99',
            isNegative: true,
          ),
          const SizedBox(height: 24),
          const Text(
            'Previous Month',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildTransactionItem(
            context,
            icon: Icons.flight,
            title: 'Delta Airlines',
            date: '28 Feb 2026, 18:30 PM',
            amount: '-\$450.00',
            isNegative: true,
          ),
          _buildTransactionItem(
            context,
            icon: Icons.restaurant,
            title: 'Gordon Ramsay Steak',
            date: '25 Feb 2026, 20:15 PM',
            amount: '-\$185.50',
            isNegative: true,
          ),
          _buildTransactionItem(
            context,
            icon: Icons.sync,
            title: 'Transfer to Savings',
            date: '22 Feb 2026, 09:00 AM',
            amount: '-\$500.00',
            isNegative: true,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppTheme.primaryBlue,
        unselectedItemColor: AppTheme.textLight,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Transactions'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Cards'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(
    BuildContext context, {
    required IconData icon, 
    required String title, 
    required String date, 
    required String amount, 
    required bool isNegative
  }) {
    return InkWell(
      onTap: () {
        _showTransactionDetail(context, title, amount, date, 'Successful');
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceWhite,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppTheme.textDark, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(
                      color: AppTheme.textLight,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Re-added Text for amount that was missing from snippet before manually, wait, there's amount
            Text(
              amount,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: isNegative ? AppTheme.textDark : AppTheme.success,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
