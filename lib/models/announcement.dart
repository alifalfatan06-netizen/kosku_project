// ============================================================
// announcement.dart  -  MODEL ANNOUNCEMENT
// PEMILIK: ANGGOTA 4  |  Modul LAYANAN
// TODO: samakan nama key JSON di fromJson/toJson dengan field API kalian.
// ============================================================
import '../utils/helpers.dart';
import 'base_model.dart';

class Announcement extends BaseModel {
  @override
  final dynamic id;
  final String judul;
  final String isi;
  final String tanggal;

  Announcement({this.id, required this.judul, required this.isi, required this.tanggal});

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] ?? json['_id'],
      judul: asStr(json['judul']),
      isi: asStr(json['isi']),
      tanggal: asStr(json['tanggal']),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'judul': judul,
        'isi': isi,
        'tanggal': tanggal,
      };
}
