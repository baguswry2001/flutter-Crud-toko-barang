import 'package:flutter/material.dart';
import 'package:database/Model/barang.dart';
import 'package:database/service/service.dart';
import 'package:database/style/style.dart';
import 'package:database/helper/helper.dart';

class HapusBarangPage extends StatefulWidget {
  const HapusBarangPage({super.key});

  @override
  State<HapusBarangPage> createState() => _HapusBarangPageState();
}

class _HapusBarangPageState extends State<HapusBarangPage> {
  late Future<List<Barang>> _barangFuture;
  bool _isDeleting = false;

  @override
  void initState() {
    super.initState();
    _barangFuture = ApiService.fetchBarangList();
  }

  Future<void> _refreshBarang() async {
    final future = ApiService.fetchBarangList();
    setState(() {
      _barangFuture = future;
    });
    await future;
  }

  Future<void> _handleDelete(Barang barang) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: Text('Apakah Anda yakin ingin menghapus barang "${barang.namaBarang}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    setState(() {
      _isDeleting = true;
    });

    try {
      final response = await ApiService.deleteBarang(barang.idBarang);

      if (!mounted) return;

      if (response['success'] == true) {
        Helper.showSnackBar(
          context,
          response['message'].toString(),
          color: Colors.green,
        );
        _refreshBarang();
      } else {
        Helper.showSnackBar(
          context,
          response['message'].toString(),
        );
      }
    } catch (e) {
      if (!mounted) return;
      Helper.showSnackBar(
        context,
        'Terjadi kesalahan: ${e.toString()}',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isDeleting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Hapus Barang',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.black87),
            onPressed: _refreshBarang,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<List<Barang>>(
          future: _barangFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return _buildMessageState(
                icon: Icons.error_outline,
                title: 'Gagal memuat data',
                description: snapshot.error.toString(),
              );
            }

            final items = snapshot.data ?? [];
            if (items.isEmpty) {
              return _buildMessageState(
                icon: Icons.inventory_2_outlined,
                title: 'Belum ada barang',
                description: 'Tidak ada barang yang dapat dihapus.',
              );
            }

            if (_isDeleting) {
              return const Center(child: CircularProgressIndicator());
            }

            return RefreshIndicator(
              onRefresh: _refreshBarang,
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final barang = items[index];
                  return _buildBarangCard(barang);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBarangCard(Barang barang) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    barang.namaBarang,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow(Icons.qr_code, 'Kode', barang.kodeBarang),
            _buildInfoRow(Icons.attach_money, 'Harga Jual', Helper.formatCurrency(barang.hargaJual)),
            _buildInfoRow(Icons.inventory, 'Stok', '${barang.stok} ${barang.satuan ?? ''}'.trim()),
            if (barang.kategori != null && barang.kategori!.isNotEmpty)
              _buildInfoRow(Icons.category, 'Kategori', barang.kategori!),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _handleDelete(barang),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Hapus Barang',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppTheme.secondaryColor),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildMessageState({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return RefreshIndicator(
      onRefresh: _refreshBarang,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 64),
        children: [
          Icon(icon, size: 64, color: AppTheme.primaryColor),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.secondaryColor),
          ),
        ],
      ),
    );
  }
}

