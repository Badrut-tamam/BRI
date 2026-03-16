import 'package:flutter/material.dart';
import 'package:bri/theme.dart';

class TopupScreen extends StatefulWidget {
  const TopupScreen({super.key});

  @override
  State<TopupScreen> createState() => _TopupScreenState();
}

class _TopupScreenState extends State<TopupScreen> {
  final _phoneController = TextEditingController();
  int _selectedNominal = 0;

  final List<int> _nominals = [
    20000, 50000, 100000, 150000, 200000, 500000
  ];

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _handlePayment() {
    if (_phoneController.text.isEmpty || _selectedNominal == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter phone number and select nominal')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Top Up Successful'),
        content: Text('Successfully topped up \$${(_selectedNominal / 10000).toStringAsFixed(2)} to ${_phoneController.text}'),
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
        title: const Text('Mobile Top Up'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Enter Phone Number',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone_android, color: AppTheme.primaryBlue),
                hintText: 'e.g. 08123456789',
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 32),
            const Text(
              'Select Amount',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 2.5,
              ),
              itemCount: _nominals.length,
              itemBuilder: (context, index) {
                final amount = _nominals[index];
                final isSelected = _selectedNominal == amount;
                
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedNominal = amount;
                    });
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.primaryBlue : AppTheme.surfaceWhite,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? AppTheme.primaryBlue : Colors.grey.shade300,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '\$${(amount / 10000).toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : AppTheme.textDark,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: _handlePayment,
              child: const Text('Confirm Payment'),
            ),
          ],
        ),
      ),
    );
  }
}
