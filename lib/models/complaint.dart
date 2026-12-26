// ============================================================
// complaint.dart  -  MODEL COMPLAINT
// PEMILIK: ANGGOTA 4  |  Modul LAYANAN
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Complaint extends BaseModel {
  @override
  final dynamic id;
  final String judul;
  final String deskripsi;
  final String status;
  final String pelapor;

  Complaint({this.id, required this.judul, required this.deskripsi, required this.status, required this.pelapor});

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'] ?? json['_id'],
      judul: asStr(json['judul']),
      deskripsi: asStr(json['deskripsi']),
      status: asStr(json['status']),
      pelapor: asStr(json['pelapor']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'judul': judul,
        'deskripsi': deskripsi,
        'status': status,
        'pelapor': pelapor,
      };
}
