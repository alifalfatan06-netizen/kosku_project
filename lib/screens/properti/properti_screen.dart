// ============================================================
// properti_screen.dart  -  MENU MODUL PROPERTI (TabBar 3 resource)
// PEMILIK: ANGGOTA 1  |  Modul PROPERTI
// ============================================================
import 'package:flutter/material.dart';

import 'facility_screen.dart';
import 'room_screen.dart';
import 'room_type_screen.dart';

/// Isi tab "Kamar" di BottomNavigationBar: 3 sub-tab, satu per resource.
class PropertiScreen extends StatelessWidget {
  const PropertiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: [
            Tab(text: 'Kamar'),
            Tab(text: 'Tipe Kamar'),
            Tab(text: 'Fasilitas'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
          RoomScreen(),
          RoomTypeScreen(),
          FacilityScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
