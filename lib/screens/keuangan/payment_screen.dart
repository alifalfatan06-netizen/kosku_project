// ============================================================
// payment_screen.dart  -  HALAMAN DAFTAR PEMBAYARAN (ListView)
// PEMILIK: ANGGOTA 3  |  Modul KEUANGAN
// ============================================================
import 'package:flutter/material.dart';

import '../../models/payment.dart';
import '../../services/keuangan_service.dart';
import '../../utils/field_def.dart';
import '../../utils/helpers.dart';
import '../common/resource_list_screen.dart';

/// Halaman Pembayaran: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Payment>(
      title: 'Pembayaran',
      service: paymentService,
      isGrid: false,
      titleOf: (r) => 'Tagihan ${r.tagihan}',
      subtitleOf: (r) => '${formatRupiah(r.jumlah)} • ${r.metode} • ${r.tanggal}',
      fields: const [
        FieldDef('tagihan', 'Tagihan (ID/Keterangan)'),
        FieldDef('jumlah', 'Jumlah Bayar', type: FieldType.number),
        FieldDef('tanggal', 'Tanggal (YYYY-MM-DD)'),
        FieldDef('metode', 'Metode (tunai/transfer)'),
      ],
    );
  }
}
