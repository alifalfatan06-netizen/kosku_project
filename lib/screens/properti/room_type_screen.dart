// ============================================================
// room_type_screen.dart  -  HALAMAN DAFTAR TIPE KAMAR (ListView)
// PEMILIK: ANGGOTA 1  |  Modul PROPERTI
// ============================================================
import 'package:flutter/material.dart';

import '../../models/room_type.dart';
import '../../services/properti_service.dart';
import '../../utils/field_def.dart';
import '../common/resource_list_screen.dart';

/// Halaman Tipe Kamar: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class RoomTypeScreen extends StatelessWidget {
  const RoomTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<RoomType>(
      title: 'Tipe Kamar',
      service: roomTypeService,
      isGrid: false,
      titleOf: (r) => r.nama,
      subtitleOf: (r) => '${r.ukuran} • ${r.deskripsi}',
      fields: const [
        FieldDef('nama', 'Nama Tipe'),
        FieldDef('ukuran', 'Ukuran (mis. 3x4 m)'),
        FieldDef('deskripsi', 'Deskripsi', type: FieldType.multiline, required: false),
      ],
    );
  }
}
