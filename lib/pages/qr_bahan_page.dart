import 'package:flutter/material.dart';
import 'package:database/style/style.dart';

class QrBahanPage extends StatelessWidget {
  const QrBahanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('QR Code Bahan Bangunan'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.qr_code_scanner, size: 64, color: AppTheme.primaryColor),
              const SizedBox(height: 16),
              const Text(
                'Fitur scan/lihat QR code bahan bangunan akan ditambahkan.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


