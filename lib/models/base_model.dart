// ============================================================
// base_model.dart  -  KERANGKA SEMUA MODEL
// PEMILIK: ANGGOTA 3
// ============================================================

abstract class BaseModel {
  /// ID dari API (bisa int atau String).
  dynamic get id;

  /// Dipakai untuk mengisi form ubah dan halaman detail.
  Map<String, dynamic> toJson();
}
