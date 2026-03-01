import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart'; // Fixes 'read' error
import '../../providers/user_provider.dart'; // Fixes 'UserProvider' error

class AdminScanner extends StatelessWidget {
  const AdminScanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan Student QR")),
      body: MobileScanner(
        // 'capture' contains the QR data found by the camera
        onDetect: (BarcodeCapture capture) {
          final List<Barcode> barcodes = capture.barcodes;
          
          if (barcodes.isNotEmpty) {
            // This pulls the text/ID hidden inside the QR code
            final String code = barcodes.first.displayValue ?? "No Data";
            _confirmRedemption(context, code);
          }
        },
      ),
    );
  }

  void _confirmRedemption(BuildContext context, String code) {
    // Split the QR data: [REDEEM, Pencil, 10, 123456789]
    List<String> parts = code.split('|');
    
    if (parts.length < 3) return; // Not a valid PET-Pal QR

    String itemName = parts[1];
    int itemCost = int.parse(parts[2]);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm Redemption"),
        content: Text("Give 1 $itemName to student?\nCost: $itemCost points"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              // Deduct points from the provider
              context.read<UserProvider>().deductPoints(itemCost);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Redemption Confirmed!")),
              );
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }
}