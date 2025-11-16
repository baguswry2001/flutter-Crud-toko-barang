import 'package:database/helper/admin/ubahuser.dart';
import 'package:database/Model/User.dart';
import 'package:database/service/happusservice.dart';
import 'package:flutter/material.dart';
import 'package:database/service/tampiluserservice.dart';
import 'package:database/helper/admin/tabeluser.dart';
import 'package:database/helper/helper.dart';

class Tampiluser extends StatelessWidget {
  final TabController? tabController; // ubah jadi nullable

  const Tampiluser({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return const TampiluserPage();
  }
}

class TampiluserPage extends StatefulWidget {
  const TampiluserPage({super.key});

  @override
  State<TampiluserPage> createState() => _TampiluserPageState();
}

class _TampiluserPageState extends State<TampiluserPage> {
  final TextEditingController cari = TextEditingController();
  String idUser = "";
  List<Datum> allUsers = [];
  List<Datum> displayedUsers = [];
  bool isLoading = false;
  String? errorMessage;

  late final TampilUserService tampilUserService;

  @override
  void initState() {
    super.initState();
    tampilUserService = TampilUserService(
      baseUrl: MyUrl.getUrlDevice(),
    );
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final userResponse = await tampilUserService.getUser();

      if (userResponse.status) {
        setState(() {
          allUsers = userResponse.data;
          displayedUsers = List.from(allUsers);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Gagal memuat data: ${userResponse.message}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Kesalahan: $e';
      });
    }
  }

  void searchUser(String val) {
    setState(() {
      if (val.isEmpty) {
        displayedUsers = List.from(allUsers);
      } else {
        displayedUsers = allUsers
            .where(
              (u) =>
                  u.username.toLowerCase().contains(val.toLowerCase()) ||
                  u.email.toLowerCase().contains(val.toLowerCase()) ||
                  u.alamat.toLowerCase().contains(val.toLowerCase()) ||
                  u.name.toLowerCase().contains(val.toLowerCase()) ||
                  u.level.toLowerCase().contains(val.toLowerCase()),
            )
            .toList();
      }
    });
  }

  void _delete(
    BuildContext context,
    String iduser,
    VoidCallback onRefresh,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Yakin Anda ingin menghapus data ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text("Ya"),
          ),
        ],
      ),
    );

    // Jika user batal, hentikan eksekusi
    if (confirm != true) return;

    // Panggil service untuk hapus user
    final hapusUserService = HapusUserService(baseUrl: MyUrl.getUrlDevice());
    final result = await hapusUserService.hapusUser(iduser: iduser);

    final isSuccess = result['status'] == true;
    final message = result['message'] ?? "Terjadi kesalahan";

    // Jika berhasil, tampilkan snackbar dan refresh data
    if (isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
      onRefresh();
    } else {
      // Jika gagal, tampilkan snackbar error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data User'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 139, 0, 0),
        actions: [
          IconButton(
            onPressed: _loadUsers,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat Ulang Data',
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: cari,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.search),
                hintText: 'Cari nama atau email user...',
                suffixIcon: cari.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          cari.clear();
                          searchUser('');
                        },
                      )
                    : null,
              ),
              onChanged: searchUser,
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : errorMessage != null
                    ? Center(child: Text("Error: $errorMessage"))
                    : RefreshIndicator(
                        onRefresh: _loadUsers,
                        child: displayedUsers.isEmpty
                            ? const Center(child: Text("Tidak ada data user"))
                            : ListView.builder(
                                itemCount: displayedUsers.length,
                                itemBuilder: (context, index) {
                                  final user = displayedUsers[index];
                                  return Card(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    elevation: 2,
                                    child: ListTile(
                                      leading: const Icon(Icons.person),
                                      title: Text(
                                        user.username,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      subtitle: Text(
                                        'Alamat : ${user.alamat}\n'
                                        'Email  : ${user.email}\n'
                                        'Level  : ${user.level}\n'
                                        'ID     : ${user.iduser}',
                                      ),
                                      trailing: Wrap(
                                        spacing: 4, // jarak antar icon
                                        children: [
                                          IconButton(
                                            icon: const Icon(
                                              Icons.delete,
                                              size: 18,
                                              color: Color.fromARGB(
                                                255,
                                                167,
                                                21,
                                                11,
                                              ),
                                            ),
                                            onPressed: () => _delete(
                                              context,
                                              user.iduser,
                                              _loadUsers,
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.update,
                                              size: 18,
                                              color: Color.fromARGB(
                                                255,
                                                167,
                                                21,
                                                11,
                                              ),
                                            ),
                                            onPressed: () =>
                                                Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder: (context) => UbahUser(
                                                  idUser: user.iduser,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
          ),
        ],
      ),
    );
  }
}
