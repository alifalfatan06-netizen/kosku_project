// ============================================================
// facility.dart  -  MODEL FACILITY
// PEMILIK: ANGGOTA 1  |  Modul PROPERTI
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Facility extends BaseModel {
  @override
  final dynamic id;
  final String nama;
  final String deskripsi;

  Facility({this.id, required this.nama, required this.deskripsi});

  factory Facility.fromJson(Map<String, dynamic> json) {
    return Facility(
      id: json['id'] ?? json['_id'],
      nama: asStr(json['nama']),
      deskripsi: asStr(json['deskripsi']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'nama': nama,
        'deskripsi': deskripsi,
      };
}
