import 'package:flutter/material.dart';
import 'package:database/helper/admin/dash.dart';
import 'package:database/helper/admin/tampiluser.dart';
import 'package:database/register.dart';
import 'package:database/helper/admin/ubahuser.dart';

class Tabuser extends StatelessWidget {
  const Tabuser({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabuserPage();
  }
}

class TabuserPage extends StatefulWidget {
  const TabuserPage({super.key});

  @override
  State<TabuserPage> createState() => _TabuserPageState();
}

class _TabuserPageState extends State<TabuserPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    // Tab controller dengan dua tab: Tampil Data dan Tambah Data
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      setState(() {}); // agar judul ikut berubah saat tab berpindah
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  // Menentukan judul berdasarkan tab yang aktif
  String get currentTitle {
    switch (tabController.index) {
      case 0:
        return 'Tampil Data';
      case 1:
        return 'Tambah Data';
      default:
        return 'Manajemen User';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          currentTitle,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 139, 0, 0),
        bottom: TabBar(
          controller: tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(
              text: 'Tampil Data',
              icon: Icon(Icons.list_rounded, color: Colors.white),
            ),
            Tab(
              text: 'Tambah Data',
              icon: Icon(Icons.person_add, color: Colors.white),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            tooltip: "Dashboard",
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const MenubuttomPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: TabBarView(
        controller: tabController,
        children: const [
          Tampiluser(tabController: null),
          RegisterPage(), // Halaman tambah data
        ],
      ),
    );
  }
}
