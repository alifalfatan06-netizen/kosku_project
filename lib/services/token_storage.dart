// ============================================================
// token_storage.dart  -  PENYIMPANAN TOKEN DI PERANGKAT
// PEMILIK: ANGGOTA 1 (Ketua)
// Token disimpan di shared_preferences (TIDAK di-hardcode).
// ============================================================
import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const String _key = 'auth_token';

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
