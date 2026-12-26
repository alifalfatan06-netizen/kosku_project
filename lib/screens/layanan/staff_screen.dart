// ============================================================
// staff_screen.dart  -  HALAMAN DAFTAR PETUGAS (ListView)
// PEMILIK: ANGGOTA 4  |  Modul LAYANAN
// ============================================================
import 'package:flutter/material.dart';

import '../../models/staff.dart';
import '../../services/layanan_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Petugas: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Staff>(
      title: 'Petugas',
      service: staffService,
      isGrid: false,
      titleOf: (r) => r.nama,
      subtitleOf: (r) => '${r.bidang} • ${r.telepon}',
      fields: const [
        FieldDef('nama', 'Nama Petugas'),
        FieldDef('telepon', 'No. Telepon'),
        FieldDef('bidang', 'Bidang (mis. listrik, air)'),
      ],
    );
  }
}
