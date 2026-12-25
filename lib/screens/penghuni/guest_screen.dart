// ============================================================
// guest_screen.dart  -  HALAMAN DAFTAR TAMU (ListView)
// PEMILIK: ANGGOTA 2  ||  Modul PENGHUNI
// ============================================================
import 'package:flutter/material.dart';

import '../../models/guest.dart';
import '../../services/penghuni_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Tamu: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class GuestScreen extends StatelessWidget {
  const GuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Guest>(
      title: 'Tamu',
      service: guestService,
      isGrid: false,
      titleOf: (r) => r.nama,
      subtitleOf: (r) => '${r.tanggal} • ${r.keperluan}',
      fields: const [
        FieldDef('nama', 'Nama Tamu'),
        FieldDef('tanggal', 'Tanggal Kunjungan (YYYY-MM-DD)'),
        FieldDef('keperluan', 'Keperluan', type: FieldType.multiline, required: false),
      ],
    );
  }
}
