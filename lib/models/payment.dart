// ============================================================
// payment.dart  -  MODEL PAYMENT
// PEMILIK: ANGGOTA 3  |  Modul KEUANGAN
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Payment extends BaseModel {
  @override
  final dynamic id;
  final String tagihan;
  final num jumlah;
  final String tanggal;
  final String metode;

  Payment({this.id, required this.tagihan, required this.jumlah, required this.tanggal, required this.metode});

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'] ?? json['_id'],
      tagihan: asStr(json['tagihan']),
      jumlah: asNum(json['jumlah']),
      tanggal: asStr(json['tanggal']),
      metode: asStr(json['metode']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'tagihan': tagihan,
        'jumlah': jumlah,
        'tanggal': tanggal,
        'metode': metode,
      };
}
