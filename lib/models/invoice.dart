// ============================================================
// invoice.dart  -  MODEL INVOICE
// PEMILIK: ANGGOTA 3  |  Modul KEUANGAN
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Invoice extends BaseModel {
  @override
  final dynamic id;
  final String penghuni;
  final String bulan;
  final num jumlah;
  final String status;

  Invoice({this.id, required this.penghuni, required this.bulan, required this.jumlah, required this.status});

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'] ?? json['_id'],
      penghuni: asStr(json['penghuni']),
      bulan: asStr(json['bulan']),
      jumlah: asNum(json['jumlah']),
      status: asStr(json['status']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'penghuni': penghuni,
        'bulan': bulan,
        'jumlah': jumlah,
        'status': status,
      };
}
