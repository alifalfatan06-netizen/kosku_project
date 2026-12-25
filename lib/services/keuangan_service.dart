// ============================================================
// keuangan_service.dart  -  PEMANGGILAN API MODUL KEUANGAN
// PEMILIK: ANGGOTA 3
// Tiap resource = 1 CrudService (GET daftar/detail, POST, PUT, DELETE).
// Pemanggilan API sengaja ditaruh di services/, bukan di widget halaman.
// ============================================================
import '../models/invoice.dart';
import '../models/payment.dart';
import '../models/expense.dart';
import '../utils/constants.dart';
import 'crud_service.dart';

final invoiceService = CrudService<Invoice>(
  endpoint: Endpoints.invoices,
  fromJson: Invoice.fromJson,
);

final paymentService = CrudService<Payment>(
  endpoint: Endpoints.payments,
  fromJson: Payment.fromJson,
);

final expenseService = CrudService<Expense>(
  endpoint: Endpoints.expenses,
  fromJson: Expense.fromJson,
);
