// ============================================================
// expense_screen.dart  -  HALAMAN DAFTAR PENGELUARAN (ListView)
// PEMILIK: ANGGOTA 3  |  Modul KEUANGAN
// ============================================================
import 'package:flutter/material.dart';

import '../../models/expense.dart';
import '../../services/keuangan_service.dart';
import '../../utils/field_def.dart';
import '../../utils/helpers.dart';
import '../common/resource_list_screen.dart';

/// Halaman Pengeluaran: GET daftar, tambah (POST), ubah (PUT), hapus (DELETE).
/// TODO: sesuaikan key FieldDef dengan field API kalian.
class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResourceListScreen<Expense>(
      title: 'Pengeluaran',
      service: expenseService,
      isGrid: false,
      titleOf: (r) => r.keterangan,
      subtitleOf: (r) => '${formatRupiah(r.jumlah)} • ${r.tanggal}',
      fields: const [
        FieldDef('keterangan', 'Keterangan'),
        FieldDef('jumlah', 'Jumlah', type: FieldType.number),
        FieldDef('tanggal', 'Tanggal (YYYY-MM-DD)'),
      ],
    );
  }
}
