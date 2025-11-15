import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  // Function to show a placeholder confirmation dialog
  Future<void> _showConfirmationDialog(BuildContext context) async {
    final String? action = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Konfirmasi Aksi', style: TextStyle(color: Colors.black87)),
        content: const Text('Pilih aksi yang ingin Anda catat:', style: TextStyle(color: Colors.black54)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('Berangkat'),
            child: const Text('Berangkat', style: TextStyle(color: Colors.grey)),
          ),
          // Placeholder for a filled button
          GestureDetector(
            onTap: () => Navigator.of(dialogContext).pop('Pulang'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.grey[400],
              child: const Text('Pulang', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );

    if (action != null) {
      // Simulate a successful action and navigate back
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Placeholder: Aksi "$action" berhasil dicatat.'), backgroundColor: Colors.grey[600]),
      );
      context.pop();
    } else {
      // If user cancels dialog, just pop the screen
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: const Text('Scan QR Code'),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Placeholder for Camera View
            Container(
              width: 250,
              height: 250,
              color: Colors.grey[200],
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.qr_code_scanner, size: 100, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  const Text('Camera View Placeholder', style: TextStyle(color: Colors.black54)),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Arahkan kamera ke QR Code',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            // Button to simulate a scan
            ElevatedButton(
              onPressed: () => _showConfirmationDialog(context),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[400]),
              child: const Text('Simulasikan Scan Berhasil'),
            ),
          ],
        ),
      ),
    );
  }
}