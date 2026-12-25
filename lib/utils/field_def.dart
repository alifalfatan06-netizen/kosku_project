// ============================================================
// field_def.dart  -  DEFINISI KOLOM FORM & DETAIL
// PEMILIK: ANGGOTA 3
// Dipakai semua anggota untuk menentukan isi form tambah/ubah.
// ============================================================

enum FieldType { text, number, multiline, imageUrl }

class FieldDef {
  /// Nama key pada JSON (harus sama dengan field di API).
  final String key;

  /// Label yang tampil di form dan halaman detail.
  final String label;
  final FieldType type;
  final bool required;

  const FieldDef(
    this.key,
    this.label, {
    this.type = FieldType.text,
    this.required = true,
  });
}
