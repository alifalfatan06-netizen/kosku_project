// ============================================================
// expense.dart  -  MODEL EXPENSE
// PEMILIK: ANGGOTA 3  |  Modul KEUANGAN
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Expense extends BaseModel {
  @override
  final dynamic id;
  final String keterangan;
  final num jumlah;
  final String tanggal;

  Expense({this.id, required this.keterangan, required this.jumlah, required this.tanggal});

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] ?? json['_id'],
      keterangan: asStr(json['keterangan']),
      jumlah: asNum(json['jumlah']),
      tanggal: asStr(json['tanggal']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'keterangan': keterangan,
        'jumlah': jumlah,
        'tanggal': tanggal,
      };
}
