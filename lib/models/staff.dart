// ============================================================
// staff.dart  -  MODEL STAFF
// PEMILIK: ANGGOTA 4  |  Modul LAYANAN
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Staff extends BaseModel {
  @override
  final dynamic id;
  final String nama;
  final String telepon;
  final String bidang;

  Staff({this.id, required this.nama, required this.telepon, required this.bidang});

  factory Staff.fromJson(Map<String, dynamic> json) {
    return Staff(
      id: json['id'] ?? json['_id'],
      nama: asStr(json['nama']),
      telepon: asStr(json['telepon']),
      bidang: asStr(json['bidang']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'nama': nama,
        'telepon': telepon,
        'bidang': bidang,
      };
}
