// ============================================================
// facility_screen.dart  -  HALAMAN DAFTAR FASILITAS (ListView)
// PEMILIK: ANGGOTA 1  |  Modul PROPERTI
// ============================================================
import 'package:flutter/material.dart';

import '../../models/facility.dart';
import '../../services/properti_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Fasilitas: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class FacilityScreen extends StatelessWidget {
  const FacilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Facility>(
      title: 'Fasilitas',
      service: facilityService,
      isGrid: false,
      titleOf: (r) => r.nama,
      subtitleOf: (r) => r.deskripsi,
      fields: const [
        FieldDef('nama', 'Nama Fasilitas'),
        FieldDef('deskripsi', 'Deskripsi', type: FieldType.multiline, required: false),
      ],
    );
  }
}
