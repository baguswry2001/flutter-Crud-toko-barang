import 'package:flutter/material.dart';
import 'package:database/service/service.dart';
import 'package:database/style/style.dart';
import 'package:database/pages/daftar_stok_page.dart';
import 'package:database/pages/input_barang_page.dart';
import 'package:database/pages/hapus_barang_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.85,
            children: [
              // Grid Menu 1: Data Produk
              _buildMenuCard(
                context,
                title: 'Data Produk',
                icon: Icons.inventory_2_outlined,
                iconColor: Colors.blue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DaftarStokPage()),
                  );
                },
              ),
              
              // Grid Menu 2: Tambah Produk
              _buildMenuCard(
                context,
                title: 'Tambah Produk',
                icon: Icons.add_box_outlined,
                iconColor: Colors.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const InputBarangPage()),
                  );
                },
              ),
              
              // Grid Menu 3: Hapus Produk
              _buildMenuCard(
                context,
                title: 'Hapus Produk',
                icon: Icons.delete_outline,
                iconColor: Colors.red,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HapusBarangPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon besar di tengah
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 48,
                ),
              ),
              const SizedBox(height: 16),
              // Judul
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }


}


