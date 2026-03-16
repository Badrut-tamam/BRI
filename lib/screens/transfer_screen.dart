import 'package:flutter/material.dart';
import 'package:bri/theme.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _accountController = TextEditingController();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();
  String _selectedTransferType = 'bank'; // 'bank', 'same', 'qr'

  @override
  void dispose() {
    _accountController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _handleTransfer() {
    // Show success dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transfer Successful'),
        content: const Text('Your transfer has been processed.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // close dialog
              Navigator.pop(context); // go back
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transfer Money'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Transfer Type Selection
            Row(
              children: [
                _buildTypeButton('Other Bank', 'bank', Icons.account_balance),
                const SizedBox(width: 12),
                _buildTypeButton('Same Bank', 'same', Icons.sync),
                const SizedBox(width: 12),
                _buildTypeButton('QR Pay', 'qr', Icons.qr_code_2),
              ],
            ),
            const SizedBox(height: 32),

            // Form Fields
            const Text(
              'Transfer Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _accountController,
              decoration: const InputDecoration(
                labelText: 'Recipient Account Number',
                prefixIcon: Icon(Icons.numbers, color: AppTheme.primaryBlue),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Amount',
                prefixIcon: Icon(Icons.attach_money, color: AppTheme.primaryBlue),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (Optional)',
                prefixIcon: Icon(Icons.notes, color: AppTheme.primaryBlue),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 48),

            // Confirm Button
            ElevatedButton(
              onPressed: _handleTransfer,
              child: const Text('Confirm Transfer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeButton(String title, String type, IconData icon) {
    final isSelected = _selectedTransferType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTransferType = type;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryBlue : AppTheme.surfaceWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppTheme.primaryBlue : Colors.grey.shade300,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: AppTheme.primaryBlue.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ] : [],
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : AppTheme.textLight,
                size: 28,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppTheme.textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Ensure bold is defined or use FontWeight.bold properly
const FontWeight bold = FontWeight.bold;
