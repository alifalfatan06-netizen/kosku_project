// ============================================================
// keuangan_screen.dart  -  MENU MODUL KEUANGAN (TabBar 3 resource)
// PEMILIK: ANGGOTA 3  |  Modul KEUANGAN
// ============================================================
import 'package:flutter/material.dart';

import 'expense_screen.dart';
import 'invoice_screen.dart';
import 'payment_screen.dart';

/// Isi tab "Tagihan" di BottomNavigationBar: 3 sub-tab, satu per resource.
class KeuanganScreen extends StatelessWidget {
  const KeuanganScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: [
            Tab(text: 'Tagihan'),
            Tab(text: 'Pembayaran'),
            Tab(text: 'Pengeluaran'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
          InvoiceScreen(),
          PaymentScreen(),
          ExpenseScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
