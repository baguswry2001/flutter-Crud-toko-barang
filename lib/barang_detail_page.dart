import 'package:flutter/material.dart';

import 'package:database/Model/barang.dart';
import 'package:database/helper/helper.dart';
import 'package:database/service/service.dart';

class BarangDetailPage extends StatefulWidget {
  const BarangDetailPage({super.key, required this.barang});

  final Barang barang;

  @override
  State<BarangDetailPage> createState() => _BarangDetailPageState();
}

class _BarangDetailPageState extends State<BarangDetailPage> {
  late Future<Barang> _detailFuture;

  @override
  void initState() {
    super.initState();
    _detailFuture = _loadDetail();
  }

  Future<Barang> _loadDetail() async {
    try {
      return await ApiService.fetchBarangDetail(widget.barang.idBarang);
    } catch (_) {
      // Jika gagal mengambil detail terbaru, gunakan data awal
      return widget.barang;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Barang'),
      ),
      body: FutureBuilder<Barang>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Gagal memuat detail barang: ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final barang = snapshot.data ?? widget.barang;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        barang.namaBarang,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Kode ${barang.kodeBarang}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      if (barang.deskripsi != null && barang.deskripsi!.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Text(
                          barang.deskripsi!,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildDetailRow('Kategori', barang.kategori ?? '-'),
                      _buildDetailRow('Satuan', barang.satuan ?? '-'),
                      _buildDetailRow('Harga Beli', Helper.formatCurrency(barang.hargaBeli)),
                      _buildDetailRow('Harga Jual', Helper.formatCurrency(barang.hargaJual)),
                      _buildDetailRow('Stok', '${barang.stok} ${barang.satuan ?? ''}'.trim()),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Riwayat Pembaruan',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      _buildDetailRow(
                        'Dibuat',
                        barang.createdAt != null
                            ? '${Helper.formatDate(barang.createdAt!)} ${Helper.formatTime(barang.createdAt!)}'
                            : '-',
                      ),
                      _buildDetailRow(
                        'Diupdate',
                        barang.updatedAt != null
                            ? '${Helper.formatDate(barang.updatedAt!)} ${Helper.formatTime(barang.updatedAt!)}'
                            : '-',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(value),
          ),
        ],
      ),
    );
  }
}



