import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../providers/user_provider.dart';
import '../../models/item_model.dart';

class RedemptionPage extends StatelessWidget {
  RedemptionPage({super.key});

  // Mock data for school supplies
  final List<RedemptionItem> items = [
    RedemptionItem(name: "Pencil", cost: 10, icon: "edit"),
    RedemptionItem(name: "Notebook", cost: 50, icon: "book"),
    RedemptionItem(name: "Ballpen", cost: 15, icon: "draw"),
    RedemptionItem(name: "Eraser", cost: 5, icon: "auto_fix_normal"),
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Redeem Rewards")),
      body: Column(
        children: [
          // Current Points Display
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.green.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Your Balance:", style: TextStyle(fontSize: 18)),
                Text("${user?.points ?? 0} pts", 
                     style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
              ],
            ),
          ),
          // Items Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.inventory_2, size: 50, color: Colors.green),
                      const SizedBox(height: 10),
                      Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text("${item.cost} points"),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: (user != null && user.points >= item.cost)
                            ? () => _showConfirmation(context, item)
                            : null, // Disable button if not enough points
                        child: const Text("Redeem"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirmation(BuildContext context, RedemptionItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Redeem ${item.name}?"),
        content: Text("This will generate a QR code for ${item.cost} points."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showQR(context, item);
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }

  void _showQR(BuildContext context, RedemptionItem item) {
    // Unique data for the admin to scan
    String qrData = "REDEEM|${item.name}|${item.cost}|${DateTime.now().millisecondsSinceEpoch}";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Present this to the Admin", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            QrImageView(data: qrData, size: 200),
            const SizedBox(height: 10),
            Text("Item: ${item.name}"),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Done")),
          ],
        ),
      ),
    );
  }
}