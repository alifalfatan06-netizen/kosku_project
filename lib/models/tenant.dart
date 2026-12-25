// ============================================================
// tenant.dart  -  MODEL TENANT
// PEMILIK: ANGGOTA 2  ||  Modul PENGHUNI
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Tenant extends BaseModel {
  @override
  final dynamic id;
  final String nama;
  final String telepon;
  final String email;
  final String kamar;

  Tenant({this.id, required this.nama, required this.telepon, required this.email, required this.kamar});

  factory Tenant.fromJson(Map<String, dynamic> json) {
    return Tenant(
      id: json['id'] ?? json['_id'],
      nama: asStr(json['nama']),
      telepon: asStr(json['telepon']),
      email: asStr(json['email']),
      kamar: asStr(json['kamar']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'nama': nama,
        'telepon': telepon,
        'email': email,
        'kamar': kamar,
      };
}
