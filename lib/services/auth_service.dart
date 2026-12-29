// ============================================================
// auth_service.dart  -  LOGIN / LOGOUT
// PEMILIK: ANGGOTA 1 (Ketua)
// Login = POST ke endpoint login, token dari respons disimpan.
// ============================================================
import '../utils/constants.dart';
import 'api_service.dart';
import 'token_storage.dart';

class AuthService {
  /// Kirim email & password ke API. Jika sukses, token disimpan di perangkat.
  /// TODO: jika API kalian memakai "username" bukan "email", ubah key di bawah.
  static Future<void> login(String email, String password) async {
    try {
      final res = await ApiService.post(
        Endpoints.login,
        {'email': email, 'password': password},
        auth: false, // endpoint login belum butuh token
      );
      final token = _extractToken(res);
      if (token == null) {
        throw ApiException(
            'Login berhasil tetapi token tidak ditemukan pada respons API.');
      }
      await TokenStorage.saveToken(token);
    } on ApiException catch (e) {
      if (e.statusCode == 401 || e.statusCode == 422) {
        throw ApiException('Email atau password salah.', e.statusCode);
      }
      rethrow;
    }
  }

  /// Logout = hapus token dari perangkat.
  static Future<void> logout() => TokenStorage.clear();

  static Future<bool> isLoggedIn() async {
    final token = await TokenStorage.getToken();
    return token != null && token.isNotEmpty;
  }

  /// Mencari token di beberapa bentuk respons yang umum.
  /// Sesuaikan jika respons API kalian berbeda.
  static String? _extractToken(dynamic res) {
    if (res is! Map) return null;
    final direct = res['token'] ?? res['access_token'];
    if (direct != null) return direct.toString();
    final data = res['data'];
    if (data is Map) {
      final nested = data['token'] ?? data['access_token'];
      if (nested != null) return nested.toString();
    }
    return null;
  }
}
