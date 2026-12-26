// ============================================================
// layanan_screen.dart  -  MENU MODUL LAYANAN (TabBar 3 resource)
// PEMILIK: ANGGOTA 4  |  Modul LAYANAN
// ============================================================
import 'package:flutter/material.dart';

import 'announcement_screen.dart';
import 'complaint_screen.dart';
import 'staff_screen.dart';

/// Isi tab "Keluhan" di BottomNavigationBar: 3 sub-tab, satu per resource.
class LayananScreen extends StatelessWidget {
  const LayananScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: [
            Tab(text: 'Keluhan'),
            Tab(text: 'Pengumuman'),
            Tab(text: 'Petugas'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
          ComplaintScreen(),
          AnnouncementScreen(),
          StaffScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
