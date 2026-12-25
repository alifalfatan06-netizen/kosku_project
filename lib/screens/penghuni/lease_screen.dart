// ============================================================
// lease_screen.dart  -  HALAMAN DAFTAR KONTRAK SEWA (ListView)
// PEMILIK: ANGGOTA 2  ||  Modul PENGHUNI
// ============================================================
import 'package:flutter/material.dart';

import '../../models/lease.dart';
import '../../services/penghuni_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Kontrak Sewa: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class LeaseScreen extends StatelessWidget {
  const LeaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Lease>(
      title: 'Kontrak Sewa',
      service: leaseService,
      isGrid: false,
      titleOf: (r) => '${r.penghuni} - Kamar ${r.kamar}',
      subtitleOf: (r) => '${r.tanggalMulai} s/d ${r.tanggalSelesai}',
      fields: const [
        FieldDef('penghuni', 'Nama Penghuni'),
        FieldDef('kamar', 'Nomor Kamar'),
        FieldDef('tanggal_mulai', 'Tanggal Mulai (YYYY-MM-DD)'),
        FieldDef('tanggal_selesai', 'Tanggal Selesai (YYYY-MM-DD)'),
      ],
    );
  }
}
