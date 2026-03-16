import 'package:flutter/material.dart';
import 'package:bri/theme.dart';

class BillPaymentScreen extends StatelessWidget {
  const BillPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pay Bills'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const Text(
            'Select Biller',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildBillOption(context, 'Electricity', Icons.bolt, Colors.amber),
          _buildBillOption(context, 'Internet & TV', Icons.wifi, Colors.blue),
          _buildBillOption(context, 'Water Utility', Icons.water_drop, Colors.lightBlue),
          _buildBillOption(context, 'Credit Card', Icons.credit_card, AppTheme.primaryBlue),
          _buildBillOption(context, 'Mobile Postpaid', Icons.phone_android, Colors.green),
          _buildBillOption(context, 'Insurance', Icons.health_and_safety, Colors.teal),
        ],
      ),
    );
  }

  Widget _buildBillOption(BuildContext context, String title, IconData icon, Color iconColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppTheme.textLight),
        onTap: () {
          _showPaymentConfirmation(context, title);
        },
      ),
    );
  }

  void _showPaymentConfirmation(BuildContext context, String billType) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm $billType Payment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Are you sure you want to proceed to pay your $billType bill?'),
            const SizedBox(height: 16),
            const Text('Amount:', style: TextStyle(color: AppTheme.textLight)),
            const Text('\$50.00', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppTheme.textLight)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$billType Payment Successful!'),
                  backgroundColor: AppTheme.success,
                ),
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}
