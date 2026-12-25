// ============================================================
// guest.dart  -  MODEL GUEST
// PEMILIK: ANGGOTA 2  ||  Modul PENGHUNI
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Guest extends BaseModel {
  @override
  final dynamic id;
  final String nama;
  final String tanggal;
  final String keperluan;

  Guest({this.id, required this.nama, required this.tanggal, required this.keperluan});

  factory Guest.fromJson(Map<String, dynamic> json) {
    return Guest(
      id: json['id'] ?? json['_id'],
      nama: asStr(json['nama']),
      tanggal: asStr(json['tanggal']),
      keperluan: asStr(json['keperluan']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'nama': nama,
        'tanggal': tanggal,
        'keperluan': keperluan,
      };
}
