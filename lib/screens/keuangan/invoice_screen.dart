// ============================================================
// invoice_screen.dart  -  HALAMAN DAFTAR TAGIHAN (ListView)
// PEMILIK: ANGGOTA 3  |  Modul KEUANGAN
// ============================================================
import 'package:flutter/material.dart';

import '../../models/invoice.dart';
import '../../services/keuangan_service.dart';
import '../../utils/field_def.dart';
import '../../utils/helpers.dart';
import '../common/resource_list_screen.dart';

/// Halaman Tagihan: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Invoice>(
      title: 'Tagihan',
      service: invoiceService,
      isGrid: false,
      titleOf: (r) => '${r.penghuni} - ${r.bulan}',
      subtitleOf: (r) => '${formatRupiah(r.jumlah)} • ${r.status}',
      fields: const [
        FieldDef('penghuni', 'Nama Penghuni'),
        FieldDef('bulan', 'Bulan (mis. 2026-12)'),
        FieldDef('jumlah', 'Jumlah Tagihan', type: FieldType.number),
        FieldDef('status', 'Status (lunas/belum)'),
      ],
    );
  }
}
