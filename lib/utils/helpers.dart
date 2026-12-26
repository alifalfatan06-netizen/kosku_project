// ============================================================
// helpers.dart  -  FUNGSI BANTU UMUM
// PEMILIK: ANGGOTA 4
// ============================================================

/// Mengubah nilai apa pun dari JSON menjadi String aman (null -> '').
String asStr(dynamic v) => v?.toString() ?? '';

/// Mengubah nilai apa pun dari JSON menjadi angka aman (gagal -> 0).
num asNum(dynamic v) => v is num ? v : (num.tryParse('$v') ?? 0);

/// Format angka menjadi Rupiah, contoh: 1500000 -> "Rp 1.500.000".
String formatRupiah(num v) {
  final s = v.round().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return 'Rp $b';
}
