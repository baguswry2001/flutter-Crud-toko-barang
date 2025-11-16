import 'dart:convert';

class Barang {
  final int idBarang;
  final String kodeBarang;
  final String namaBarang;
  final String? kategori;
  final String? satuan;
  final double hargaBeli;
  final double hargaJual;
  final int stok;
  final String? deskripsi;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Barang({
    required this.idBarang,
    required this.kodeBarang,
    required this.namaBarang,
    required this.hargaBeli,
    required this.hargaJual,
    required this.stok,
    this.kategori,
    this.satuan,
    this.deskripsi,
    this.createdAt,
    this.updatedAt,
  });

  factory Barang.fromJson(Map<String, dynamic> json) {
    double asDouble(dynamic value) {
      if (value == null) return 0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      return double.tryParse(value.toString()) ?? 0;
    }

    int asInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      return int.tryParse(value.toString()) ?? 0;
    }

    DateTime? asDate(dynamic value) {
      if (value == null || value.toString().isEmpty) return null;
      return DateTime.tryParse(value.toString());
    }

    return Barang(
      idBarang: asInt(json['id_barang']),
      kodeBarang: json['kode_barang']?.toString() ?? '',
      namaBarang: json['nama_barang']?.toString() ?? '',
      kategori: json['kategori']?.toString(),
      satuan: json['satuan']?.toString(),
      hargaBeli: asDouble(json['harga_beli']),
      hargaJual: asDouble(json['harga_jual']),
      stok: asInt(json['stok']),
      deskripsi: json['deskripsi']?.toString(),
      createdAt: asDate(json['created_at']),
      updatedAt: asDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_barang': idBarang,
      'kode_barang': kodeBarang,
      'nama_barang': namaBarang,
      'kategori': kategori,
      'satuan': satuan,
      'harga_beli': hargaBeli,
      'harga_jual': hargaJual,
      'stok': stok,
      'deskripsi': deskripsi,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

List<Barang> barangListFromJson(String source) {
  final decoded = jsonDecode(source);
  if (decoded is List) {
    return decoded.map((item) => Barang.fromJson(item as Map<String, dynamic>)).toList();
  }
  if (decoded is Map<String, dynamic> && decoded['data'] is List) {
    return (decoded['data'] as List).map((e) => Barang.fromJson(e as Map<String, dynamic>)).toList();
  }
  return [];
}

