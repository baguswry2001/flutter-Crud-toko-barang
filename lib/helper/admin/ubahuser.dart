import 'package:database/helper/admin/dash.dart';
import 'package:database/helper/admin/tabeluser.dart';
import 'package:database/helper/admin/tampiluser.dart';
import 'package:database/helper/helper.dart';
import 'package:database/style/style.dart';
import 'package:database/service/ubahservice.dart';
import 'package:flutter/material.dart';

class UbahUser extends StatefulWidget {
  final String idUser; // ID user yang akan diubah

  const UbahUser({super.key, required this.idUser});

  @override
  State<UbahUser> createState() => _UbahUserState();
}

class _UbahUserState extends State<UbahUser> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController iduserController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();

  bool isLoading = false;
  bool isFetching = true;

  late final UbahUserService ubahuserservice;

  @override
  void initState() {
    super.initState();
    ubahuserservice = UbahUserService(
      baseUrl: MyUrl.getUrlDevice(),
    );
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final result = await ubahuserservice.getUserByid(idUser: widget.idUser);

      if (result['status'] == true && result['data'] != null) {
        final dynamic data = result['data'];
        Map<String, dynamic>? user;

        if (data is List && data.isNotEmpty) {
          user = data.first;
        } else if (data is Map<String, dynamic>) {
          user = data;
        }

        if (user != null) {
          setState(() {
            iduserController.text = user!['iduser']?.toString() ?? '';
            passwordController.text = user['password'] ?? '';
            usernameController.text = user['username'] ?? '';
            namaController.text = user['name'] ?? '';
            emailController.text = user['email'] ?? '';
            alamatController.text = user['alamat'] ?? '';
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Data user kosong")),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Data tidak ditemukan')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memuat data: $e')),
      );
    } finally {
      setState(() => isFetching = false);
    }
  }

  Future<void> _ubahData() async {
    if (!_formKey.currentState!.validate()) return;

    final iduser = iduserController.text.trim();
    final nama = namaController.text.trim();
    final username = usernameController.text.trim();
    final email = emailController.text.trim();
    final alamat = alamatController.text.trim();
    final password = passwordController.text.trim();

    if (iduser.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("ID User tidak boleh kosong")),
      );
      return;
    }

    setState(() => isLoading = true);

    final result = await ubahuserservice.updateUser(
      iduser: iduser,
      nama: nama,
      username: username,
      password: password,
      email: email,
      alamat: alamat,
      level: '2',
    );

    setState(() => isLoading = false);

    if (result['status'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'] ?? "Data berhasil diubah")),
      );

      // Kembali ke halaman tampil user
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'] ?? "Gagal mengubah data")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ubah Data User"),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: isFetching
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Text(
                      'Edit Data Pengguna',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: iduserController,
                      decoration: const InputDecoration(labelText: 'ID User'),
                      readOnly: true,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: usernameController,
                      decoration: const InputDecoration(labelText: 'Username'),
                      validator: (v) => v!.isEmpty ? 'Masukkan username' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: passwordController,
                      decoration: const InputDecoration(
                        labelText: 'Password Baru',
                      ),
                      obscureText: true,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: namaController,
                      decoration: const InputDecoration(labelText: 'Nama'),
                      validator: (v) => v!.isEmpty ? 'Masukkan nama' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email),
                      ),
                      validator: (v) => v!.isEmpty ? 'Masukkan email' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: alamatController,
                      decoration: const InputDecoration(labelText: 'Alamat'),
                      validator: (v) => v!.isEmpty ? 'Masukkan alamat' : null,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: isLoading ? null : _ubahData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 139, 0, 0),
                        minimumSize: const Size(double.infinity, 45),
                      ),
                      child: isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Simpan Perubahan'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
