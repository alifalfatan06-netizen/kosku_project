// ============================================================
// room_type.dart  -  MODEL ROOMTYPE
// PEMILIK: ANGGOTA 1  |  Modul PROPERTI
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class RoomType extends BaseModel {
  @override
  final dynamic id;
  final String nama;
  final String ukuran;
  final String deskripsi;

  RoomType({this.id, required this.nama, required this.ukuran, required this.deskripsi});

  factory RoomType.fromJson(Map<String, dynamic> json) {
    return RoomType(
      id: json['id'] ?? json['_id'],
      nama: asStr(json['nama']),
      ukuran: asStr(json['ukuran']),
      deskripsi: asStr(json['deskripsi']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'nama': nama,
        'ukuran': ukuran,
        'deskripsi': deskripsi,
      };
}
