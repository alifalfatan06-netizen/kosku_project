// ============================================================
// lease.dart  -  MODEL LEASE
// PEMILIK: ANGGOTA 2  ||  Modul PENGHUNI
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Lease extends BaseModel {
  @override
  final dynamic id;
  final String penghuni;
  final String kamar;
  final String tanggalMulai;
  final String tanggalSelesai;

  Lease({this.id, required this.penghuni, required this.kamar, required this.tanggalMulai, required this.tanggalSelesai});

  factory Lease.fromJson(Map<String, dynamic> json) {
    return Lease(
      id: json['id'] ?? json['_id'],
      penghuni: asStr(json['penghuni']),
      kamar: asStr(json['kamar']),
      tanggalMulai: asStr(json['tanggal_mulai']),
      tanggalSelesai: asStr(json['tanggal_selesai']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'penghuni': penghuni,
        'kamar': kamar,
        'tanggal_mulai': tanggalMulai,
        'tanggal_selesai': tanggalSelesai,
      };
}
