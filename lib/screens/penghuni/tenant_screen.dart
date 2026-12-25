// ============================================================
// tenant_screen.dart  -  HALAMAN DAFTAR PENGHUNI (ListView)
// PEMILIK: ANGGOTA 2  ||  Modul PENGHUNI
// ============================================================
import 'package:flutter/material.dart';

import '../../models/tenant.dart';
import '../../services/penghuni_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Penghuni: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class TenantScreen extends StatelessWidget {
  const TenantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Tenant>(
      title: 'Penghuni',
      service: tenantService,
      isGrid: false,
      titleOf: (r) => r.nama,
      subtitleOf: (r) => '${r.telepon} • Kamar ${r.kamar}',
      fields: const [
        FieldDef('nama', 'Nama Lengkap'),
        FieldDef('telepon', 'No. Telepon'),
        FieldDef('email', 'Email', required: false),
        FieldDef('kamar', 'Nomor Kamar'),
      ],
    );
  }
}
