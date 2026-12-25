// ============================================================
// constants.dart  -  KONFIGURASI BASE URL & ENDPOINT
// PEMILIK: ANGGOTA 1 (Ketua)  |  Endpoint tiap modul diisi anggota terkait
// ============================================================

class AppConfig {
  // Isi dengan URL backend kosku_backend yang sudah di-hosting, akhiri dengan /api
  // (bukan localhost / 10.0.2.2 / IP lokal), tanpa garis miring di akhir.
  static const String baseUrl = 'http://localhost:3000/api';
}

class Endpoints {
  // --- AUTH (Anggota 1) ---
  static const String login = '/login';

  // --- MODUL PROPERTI (Anggota 1) ---
  static const String rooms = '/kamar';
  static const String roomPhotoUpload = '/upload/foto-kamar';
  static const String roomTypes = '/tipe-kamar';
  static const String facilities = '/fasilitas';

  // --- MODUL PENGHUNI (Anggota 2) ---
  static const String tenants = '/penghuni';
  static const String leases = '/kontrak';
  static const String guests = '/tamu';

  // --- MODUL KEUANGAN (Anggota 3) ---
  static const String invoices = '/tagihan';
  static const String payments = '/pembayaran';
  static const String expenses = '/pengeluaran';

  // --- MODUL LAYANAN (Anggota 4) ---
  static const String complaints = '/keluhan';
  static const String announcements = '/pengumuman';
  static const String staff = '/petugas';
}
