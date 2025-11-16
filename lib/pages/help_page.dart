import 'package:flutter/material.dart';
import 'package:database/style/style.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Cara Penggunaan Aplikasi'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildStep(
            icon: Icons.login,
            title: 'Login',
            description: 'Masuk menggunakan username dan password yang valid.',
          ),
          _buildStep(
            icon: Icons.inventory_2_outlined,
            title: 'Data Produk',
            description: 'Lihat daftar produk yang tersedia.',
          ),
          _buildStep(
            icon: Icons.add_box_outlined,
            title: 'Tambah Produk',
            description: 'Tambah data produk baru melalui formulir.',
          ),
          _buildStep(
            icon: Icons.edit,
            title: 'Edit Produk',
            description: 'Ketuk tombol Edit pada kartu produk untuk memperbarui data.',
          ),
          _buildStep(
            icon: Icons.point_of_sale,
            title: 'Mencatat Penjualan',
            description: 'Catat transaksi penjualan pada menu penjualan.',
          ),
          _buildStep(
            icon: Icons.receipt_long,
            title: 'Daftar Transaksi',
            description: 'Lihat daftar riwayat transaksi penjualan.',
          ),
          _buildStep(
            icon: Icons.logout,
            title: 'Logout',
            description: 'Keluar dari aplikasi dengan aman.',
          ),
        ],
      ),
    );
  }

  Widget _buildStep({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryColor),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
      ),
    );
  }
}


