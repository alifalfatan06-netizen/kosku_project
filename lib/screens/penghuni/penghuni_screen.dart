// ============================================================
// penghuni_screen.dart  -  MENU MODUL PENGHUNI (TabBar 3 resource)
// PEMILIK: ANGGOTA 2  ||  Modul PENGHUNI
// ============================================================
import 'package:flutter/material.dart';

import 'guest_screen.dart';
import 'lease_screen.dart';
import 'tenant_screen.dart';

/// Isi tab "Penghuni" di BottomNavigationBar: 3 sub-tab, satu per resource.
class PenghuniScreen extends StatelessWidget {
  const PenghuniScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: [
            Tab(text: 'Penghuni'),
            Tab(text: 'Kontrak'),
            Tab(text: 'Tamu'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
          TenantScreen(),
          LeaseScreen(),
          GuestScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
