import 'package:flutter/material.dart';
import 'package:database/service/service.dart';
import 'package:database/style/style.dart';
import 'package:database/helper/helper.dart';
import 'package:database/Model/barang.dart';

class InputBarangPage extends StatefulWidget {
  const InputBarangPage({super.key, this.initial});

  final Barang? initial;

  @override
  State<InputBarangPage> createState() => _InputBarangPageState();
}

class _InputBarangPageState extends State<InputBarangPage> {
  final _formKey = GlobalKey<FormState>();
  final _kodeBarangController = TextEditingController();
  final _namaBarangController = TextEditingController();
  final _hargaBeliController = TextEditingController();
  final _hargaJualController = TextEditingController();
  final _stokController = TextEditingController();
  final _kategoriController = TextEditingController();
  final _satuanController = TextEditingController();
  final _deskripsiController = TextEditingController();
  bool _isLoading = false;

  bool get _isEditMode => widget.initial != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      final b = widget.initial!;
      _kodeBarangController.text = b.kodeBarang;
      _namaBarangController.text = b.namaBarang;
      _hargaBeliController.text = b.hargaBeli.toString();
      _hargaJualController.text = b.hargaJual.toString();
      _stokController.text = b.stok.toString();
      _kategoriController.text = b.kategori ?? '';
      _satuanController.text = b.satuan ?? '';
      _deskripsiController.text = b.deskripsi ?? '';
    }
  }

  @override
  void dispose() {
    _kodeBarangController.dispose();
    _namaBarangController.dispose();
    _hargaBeliController.dispose();
    _hargaJualController.dispose();
    _stokController.dispose();
    _kategoriController.dispose();
    _satuanController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Parse stok jika ada, atau null jika kosong
      int? stok;
      if (_stokController.text.trim().isNotEmpty) {
        stok = int.parse(_stokController.text.trim());
      }

      Map<String, dynamic> response;
      if (_isEditMode) {
        response = await ApiService.updateBarang(
          idBarang: widget.initial!.idBarang,
          kodeBarang: _kodeBarangController.text.trim(),
          namaBarang: _namaBarangController.text.trim(),
          hargaBeli: double.parse(_hargaBeliController.text.trim()),
          hargaJual: double.parse(_hargaJualController.text.trim()),
          stok: stok,
          kategori: _kategoriController.text.trim().isEmpty
              ? null
              : _kategoriController.text.trim(),
          satuan: _satuanController.text.trim().isEmpty
              ? null
              : _satuanController.text.trim(),
          deskripsi: _deskripsiController.text.trim().isEmpty
              ? null
              : _deskripsiController.text.trim(),
        );
      } else {
        response = await ApiService.createBarang(
          kodeBarang: _kodeBarangController.text.trim(),
          namaBarang: _namaBarangController.text.trim(),
          hargaBeli: double.parse(_hargaBeliController.text.trim()),
          hargaJual: double.parse(_hargaJualController.text.trim()),
          stok: stok,
          kategori: _kategoriController.text.trim().isEmpty
              ? null
              : _kategoriController.text.trim(),
          satuan: _satuanController.text.trim().isEmpty
              ? null
              : _satuanController.text.trim(),
          deskripsi: _deskripsiController.text.trim().isEmpty
              ? null
              : _deskripsiController.text.trim(),
        );
      }

      if (!mounted) return;

      if (response['success'] == true) {
        Helper.showSnackBar(
          context,
          response['message'].toString(),
          color: Colors.green,
        );

        if (_isEditMode) {
          Navigator.pop(context, true);
        } else {
          // Clear form
          _formKey.currentState!.reset();
          _kodeBarangController.clear();
          _namaBarangController.clear();
          _hargaBeliController.clear();
          _hargaJualController.clear();
          _stokController.clear();
          _kategoriController.clear();
          _satuanController.clear();
          _deskripsiController.clear();
        }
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
          _isLoading = false;
        });
      }
    }
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      hintText: label,
      filled: true,
      fillColor: Colors.grey[50],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppTheme.primaryColor,
          width: 2,
        ),
      ),
    );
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
        title: Text(
          _isEditMode ? 'Edit Barang' : 'Input Barang',
          style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    _isEditMode ? 'Perbarui data barang' : 'Tambah Barang Baru',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.secondaryColor,
                          fontSize: 16,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  // Kode Barang
                  TextFormField(
                    controller: _kodeBarangController,
                    decoration: _inputDecoration('Kode Barang', Icons.qr_code),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Kode barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Nama Barang
                  TextFormField(
                    controller: _namaBarangController,
                    decoration: _inputDecoration('Nama Barang', Icons.inventory_2_outlined),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Harga Beli
                  TextFormField(
                    controller: _hargaBeliController,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration('Harga Beli', Icons.attach_money),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Harga beli tidak boleh kosong';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Harga beli harus berupa angka';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Harga Jual
                  TextFormField(
                    controller: _hargaJualController,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration('Harga Jual', Icons.attach_money),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Harga jual tidak boleh kosong';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Harga jual harus berupa angka';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Stok (opsional)
                  TextFormField(
                    controller: _stokController,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration('Stok (opsional)', Icons.inventory),
                    validator: (value) {
                      if (value != null && value.isNotEmpty) {
                        if (int.tryParse(value) == null) {
                          return 'Stok harus berupa angka';
                        }
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Satuan
                  TextFormField(
                    controller: _satuanController,
                    decoration: _inputDecoration('Satuan (opsional)', Icons.straighten),
                  ),
                  const SizedBox(height: 16),

                  // Kategori
                  TextFormField(
                    controller: _kategoriController,
                    decoration: _inputDecoration('Kategori (opsional)', Icons.category),
                  ),
                  const SizedBox(height: 16),

                  // Deskripsi
                  TextFormField(
                    controller: _deskripsiController,
                    maxLines: 3,
                    decoration: _inputDecoration('Deskripsi (opsional)', Icons.description),
                  ),
                  const SizedBox(height: 32),

                  // Submit Button
                  ElevatedButton(
                    onPressed: _isLoading ? null : _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            _isEditMode ? 'Simpan Perubahan' : 'Simpan Barang',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

