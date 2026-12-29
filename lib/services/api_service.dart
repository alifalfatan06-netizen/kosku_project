// ============================================================
// api_service.dart  -  PEMANGGIL HTTP DASAR (package http)
// PEMILIK: ANGGOTA 2
// Semua anggota memakai class ini lewat CrudService.
// Fungsi: kirim request GET/POST/PUT/DELETE, pasang header
// "Authorization: Bearer <token>", tangani error & 401.
// ============================================================
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../utils/constants.dart';
import 'token_storage.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class ApiService {
  /// Dipanggil saat API membalas 401 (diatur di main.dart).
  static void Function()? onUnauthorized;

  static const Duration _timeout = Duration(seconds: 20);

  static Uri _uri(String path) => Uri.parse('${AppConfig.baseUrl}$path');

  static Future<Map<String, String>> _headers(bool auth) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (auth) {
      final token = await TokenStorage.getToken();
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  // ---- 4 method HTTP yang dipakai untuk CRUD ----
  static Future<dynamic> get(String path, {bool auth = true}) =>
      _send(auth, (h) => http.get(_uri(path), headers: h));

  static Future<dynamic> post(
    String path,
    Map<String, dynamic> body, {
    bool auth = true,
  }) => _send(
    auth,
    (h) => http.post(_uri(path), headers: h, body: jsonEncode(body)),
  );

  static Future<dynamic> put(
    String path,
    Map<String, dynamic> body, {
    bool auth = true,
  }) => _send(
    auth,
    (h) => http.put(_uri(path), headers: h, body: jsonEncode(body)),
  );

  static Future<dynamic> delete(String path, {bool auth = true}) =>
      _send(auth, (h) => http.delete(_uri(path), headers: h));

  static Future<String> uploadRoomPhoto(
    Uint8List bytes,
    String fileName,
  ) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        _uri(Endpoints.roomPhotoUpload),
      );
      final headers = await _headers(true);
      headers.remove('Content-Type');
      request.headers.addAll(headers);
      request.files.add(
        http.MultipartFile.fromBytes('foto', bytes, filename: fileName),
      );

      final streamed = await request.send().timeout(_timeout);
      final response = await http.Response.fromStream(streamed)
          .timeout(_timeout);
      final data = await _handle(response, true);
      if (data is Map && data['data'] is Map) {
        final photoUrl = data['data']['foto'];
        if (photoUrl is String && photoUrl.isNotEmpty) return photoUrl;
      }
      throw ApiException('Respons upload foto tidak valid.');
    } on SocketException {
      throw ApiException(
        'Tidak dapat terhubung ke server. Periksa koneksi internet.',
      );
    } on TimeoutException {
      throw ApiException('Koneksi ke server terlalu lama (timeout).');
    } on http.ClientException {
      throw ApiException('Tidak dapat terhubung ke server.');
    }
  }

  static Future<dynamic> _send(
    bool auth,
    Future<http.Response> Function(Map<String, String> headers) request,
  ) async {
    try {
      final headers = await _headers(auth);
      final res = await request(headers).timeout(_timeout);
      return await _handle(res, auth);
    } on SocketException {
      throw ApiException(
        'Tidak dapat terhubung ke server. Periksa koneksi internet.',
      );
    } on TimeoutException {
      throw ApiException('Koneksi ke server terlalu lama (timeout).');
    } on http.ClientException {
      throw ApiException('Tidak dapat terhubung ke server.');
    }
  }

  static Future<dynamic> _handle(http.Response res, bool auth) async {
    dynamic data;
    if (res.body.isNotEmpty) {
      try {
        data = jsonDecode(utf8.decode(res.bodyBytes));
      } catch (_) {
        data = null;
      }
    }

    if (res.statusCode >= 200 && res.statusCode < 300) return data;

    // Token kedaluwarsa / tidak valid -> hapus token, kembali ke login.
    if (res.statusCode == 401 && auth) {
      await TokenStorage.clear();
      onUnauthorized?.call();
      throw ApiException('Sesi berakhir, silakan login kembali.', 401);
    }

    var message = 'Terjadi kesalahan (kode ${res.statusCode}).';
    if (data is Map && data['message'] != null) {
      message = data['message'].toString();
    }
    throw ApiException(message, res.statusCode);
  }
}