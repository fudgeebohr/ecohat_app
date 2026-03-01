import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // Run 'flutter pub add intl' for date formatting
import '../../providers/user_provider.dart';


class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final history = context.watch<UserProvider>().history;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Transaction History"),
        // Move the button here
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh), // Optional: change to a relevant icon
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: history.isEmpty
          ? const Center(child: Text("No transactions yet!"))
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final tx = history[index];
                final isRedeemed = tx.type == 'redeemed';

                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isRedeemed ? Colors.orange.shade100 : Colors.green.shade100,
                    child: Icon(
                      isRedeemed ? Icons.shopping_cart : Icons.recycling,
                      color: isRedeemed ? Colors.orange : Colors.green,
                    ),
                  ),
                  title: Text(tx.itemName),
                  subtitle: Text(DateFormat('MMM dd, yyyy - hh:mm a').format(tx.date)),
                  trailing: Text(
                    "${isRedeemed ? '-' : '+'}${tx.points} pts",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isRedeemed ? Colors.red : Colors.green,
                    ),
                  ),
                );
              },
            ),
    );
  }
}