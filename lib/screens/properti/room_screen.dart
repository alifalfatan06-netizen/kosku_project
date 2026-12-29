// ============================================================
// room_screen.dart  -  HALAMAN DAFTAR KAMAR (GridView)
// PEMILIK: ANGGOTA 1  |  Modul PROPERTI
// ============================================================
import 'package:flutter/material.dart';

import '../../models/room.dart';
import '../../services/properti_service.dart';
import '../../utils/field_def.dart';
import '../../utils/helpers.dart';
import '../common/resource_list_screen.dart';

/// Halaman Kamar: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class RoomScreen extends StatelessWidget {
  const RoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Room>(
      title: 'Kamar',
      service: roomService,
      isGrid: true,
      titleOf: (r) => 'Kamar ${r.nomor}',
      subtitleOf: (r) => '${r.status} • ${formatRupiah(r.harga)}',
      imageOf: (r) => r.foto,
      fields: const [
        FieldDef('nomor', 'Nomor Kamar'),
        FieldDef('harga', 'Harga per Bulan', type: FieldType.number),
        FieldDef('status', 'Status (kosong/terisi)'),
        FieldDef('foto', 'Foto Kamar', type: FieldType.imageUrl),
      ],
    );
  }
}
