import 'package:flutter/material.dart';
import 'package:database/service/service.dart';
import 'package:database/style/style.dart';
import 'package:database/pages/daftar_stok_page.dart';
import 'package:database/pages/input_barang_page.dart';
import 'package:database/pages/hapus_barang_page.dart';
import 'package:database/pages/penjualan_page.dart';
import 'package:database/pages/qr_bahan_page.dart';
import 'package:database/pages/transaksi_page.dart';
import 'package:database/pages/help_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text(
          'selamat datang ${AuthService.getUserName() ?? 'User'}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(
              text: 'Dashboard',
              icon: Icon(Icons.dashboard),
            ),
            Tab(
              text: 'Profile',
              icon: Icon(Icons.person),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => _handleLogout(context),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          UserDashboardPage(),
          UserProfilePage(),
        ],
      ),
    );
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Logout'),
          content: const Text('Apakah Anda yakin ingin keluar?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                AuthService.clearUserData();
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text('Ya, keluar'),
            ),
          ],
        );
      },
    );
  }
}

class UserDashboardPage extends StatelessWidget {
  const UserDashboardPage({super.key});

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
              
              // Mencatat Penjualan
              _buildMenuCard(
                context,
                title: 'Mencatat Penjualan',
                icon: Icons.point_of_sale,
                iconColor: Colors.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PenjualanPage()),
                  );
                },
              ),
              
              // QR Code Bahan Bangunan
              _buildMenuCard(
                context,
                title: 'QR Code Bahan Bangunan',
                icon: Icons.qr_code_scanner,
                iconColor: Colors.purple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QrBahanPage()),
                  );
                },
              ),
              
              // Daftar Transaksi Penjualan
              _buildMenuCard(
                context,
                title: 'Daftar Transaksi Penjualan',
                icon: Icons.receipt_long,
                iconColor: Colors.teal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TransaksiPage()),
                  );
                },
              ),
              
              // Cara Penggunaan Aplikasi
              _buildMenuCard(
                context,
                title: 'Cara Penggunaan Aplikasi',
                icon: Icons.help_outline,
                iconColor: Colors.indigo,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HelpPage()),
                  );
                },
              ),
              
              // Logout
              _buildMenuCard(
                context,
                title: 'Logout',
                icon: Icons.logout,
                iconColor: Colors.brown,
                onTap: () {
                  AuthService.clearUserData();
                  Navigator.pushReplacementNamed(context, '/login');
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

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Card
              Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selamat datang, ${AuthService.getUserName() ?? 'Pengguna'}!',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Informasi akun Anda',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              
              // User Information Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Informasi Pengguna',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16),
                      _buildInfoRow('Nama', AuthService.getUserName() ?? '-'),
                      _buildInfoRow('Email', AuthService.getUserEmail() ?? '-'),
                      _buildInfoRow('Level', AuthService.getUserLevel() ?? '-'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
