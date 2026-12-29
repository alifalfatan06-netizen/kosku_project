// ============================================================
// home_screen.dart  -  MENU UTAMA (BottomNavigationBar 4 TAB)
// PEMILIK: ANGGOTA 1 (Ketua)
// Tiap tab = satu modul milik satu anggota:
//   Tab 1 Kamar    -> ANGGOTA 1 (screens/properti/)
//   Tab 2 Penghuni -> ANGGOTA 2 (screens/penghuni/)
//   Tab 3 Keuangan -> ANGGOTA 3 (screens/keuangan/)
//   Tab 4 Layanan  -> ANGGOTA 4 (screens/layanan/)
// Tombol logout di AppBar memakai AlertDialog konfirmasi.
// ============================================================
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/dialogs.dart';
import 'keuangan/keuangan_screen.dart';
import 'layanan/layanan_screen.dart';
import 'penghuni/penghuni_screen.dart';
import 'properti/properti_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  static const _titles = ['Kamar', 'Penghuni', 'Keuangan', 'Layanan'];

  // IndexedStack menjaga state tiap tab agar tidak reload saat berpindah.
  static const _pages = <Widget>[
    PropertiScreen(), // Anggota 1
    PenghuniScreen(), // Anggota 2
    KeuanganScreen(), // Anggota 3
    LayananScreen(), // Anggota 4
  ];

  Future<void> _logout() async {
    final yes = await showConfirmDialog(
      context,
      title: 'Keluar',
      message: 'Yakin ingin keluar dari akun?',
      confirmText: 'Keluar',
    );
    if (!yes) return;
    await AuthService.logout(); // hapus token
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('KosKu - ${_titles[_index]}'),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.meeting_room), label: 'Kamar'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Penghuni'),
          BottomNavigationBarItem(icon: Icon(Icons.payments), label: 'Keuangan'),
          BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: 'Layanan'),
        ],
      ),
    );
  }
}
