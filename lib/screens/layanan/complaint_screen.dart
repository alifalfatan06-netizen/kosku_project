// ============================================================
// complaint_screen.dart  -  HALAMAN DAFTAR KELUHAN (ListView)
// PEMILIK: ANGGOTA 4  |  Modul LAYANAN
// ============================================================
import 'package:flutter/material.dart';

import '../../models/complaint.dart';
import '../../services/layanan_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Keluhan: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class ComplaintScreen extends StatelessWidget {
  const ComplaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Complaint>(
      title: 'Keluhan',
      service: complaintService,
      isGrid: false,
      titleOf: (r) => r.judul,
      subtitleOf: (r) => '${r.status} • ${r.pelapor}',
      fields: const [
        FieldDef('judul', 'Judul Keluhan'),
        FieldDef('deskripsi', 'Deskripsi', type: FieldType.multiline),
        FieldDef('status', 'Status (baru/diproses/selesai)'),
        FieldDef('pelapor', 'Pelapor'),
      ],
    );
  }
}
