import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../providers/user_provider.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Student Dashboard")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Current Points: ${user?.points}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/redemption');
              },
              child: const Text("Redeem School Supplies"), // Make sure this 'child' exists
            ),
          ],
        ),
      ),
    );
  }

  void _showRedemptionQR(BuildContext context) {
    String transactionData = "TXN-${DateTime.now().millisecondsSinceEpoch}";
    showModalBottomSheet(
      context: context,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Admin Scan This:"),
            QrImageView(data: transactionData, size: 200.0),
            Text("Ref: $transactionData"),
          ],
        ),
      ),
    );
  }
}