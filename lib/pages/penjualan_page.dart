import 'package:flutter/material.dart';
import 'package:database/style/style.dart';
import 'package:database/helper/helper.dart';

class PenjualanPage extends StatelessWidget {
  const PenjualanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Mencatat Penjualan'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.point_of_sale, size: 64, color: AppTheme.primaryColor),
              const SizedBox(height: 16),
              const Text(
                'Halaman penjualan akan hadir di sini.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Gunakan halaman ini untuk mencatat transaksi penjualan.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.secondaryColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


