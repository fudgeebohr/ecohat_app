import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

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
    showDialog(
      context: context,
      barrierDismissible: false, // Prevents closing without action
      builder: (context) => AlertDialog(
        title: const Text("Confirm Redemption"),
        content: Text("Processing Ref: $code"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              // Later, we will add the logic to deduct points here
              Navigator.pop(context);
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }
}