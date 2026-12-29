// ============================================================
// room.dart  -  MODEL ROOM
// PEMILIK: ANGGOTA 1  |  Modul PROPERTI
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Room extends BaseModel {
  @override
  final dynamic id;
  final String nomor;
  final num harga;
  final String status;
  final String foto;

  Room({this.id, required this.nomor, required this.harga, required this.status, required this.foto});

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'] ?? json['_id'],
      nomor: asStr(json['nomor']),
      harga: asNum(json['harga']),
      status: asStr(json['status']),
      foto: asStr(json['foto']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'nomor': nomor,
        'harga': harga,
        'status': status,
        'foto': foto,
      };
}
