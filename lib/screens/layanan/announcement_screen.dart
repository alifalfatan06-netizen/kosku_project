// ============================================================
// announcement_screen.dart  -  HALAMAN DAFTAR PENGUMUMAN (ListView)
// PEMILIK: ANGGOTA 4  |  Modul LAYANAN
// ============================================================
import 'package:flutter/material.dart';

import '../../models/announcement.dart';
import '../../services/layanan_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Pengumuman: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class AnnouncementScreen extends StatelessWidget {
  const AnnouncementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Announcement>(
      title: 'Pengumuman',
      service: announcementService,
      isGrid: false,
      titleOf: (r) => r.judul,
      subtitleOf: (r) => '${r.tanggal} • ${r.isi}',
      fields: const [
        FieldDef('judul', 'Judul'),
        FieldDef('isi', 'Isi Pengumuman', type: FieldType.multiline),
        FieldDef('tanggal', 'Tanggal (YYYY-MM-DD)'),
      ],
    );
  }
}
