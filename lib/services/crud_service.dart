// ============================================================
// crud_service.dart  -  CRUD GENERIK UNTUK SEMUA RESOURCE
// PEMILIK: ANGGOTA 4
// GET daftar, GET detail, POST, PUT, DELETE ke satu endpoint.
// Setiap anggota membuat instance-nya di file service modulnya.
// ============================================================
import '../models/base_model.dart';
import 'api_service.dart';

class CrudService<T extends BaseModel> {
  final String endpoint;
  final T Function(Map<String, dynamic> json) fromJson;

  CrudService({required this.endpoint, required this.fromJson});

  /// GET daftar  ->  GET {endpoint}
  Future<List<T>> getAll() async {
    final res = await ApiService.get(endpoint);
    return _extractList(res)
        .whereType<Map>()
        .map((e) => fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// GET detail  ->  GET {endpoint}/{id}
  Future<T> getById(dynamic id) async {
    final res = await ApiService.get('$endpoint/$id');
    return fromJson(_extractMap(res));
  }

  /// POST (tambah)  ->  POST {endpoint}
  Future<void> create(Map<String, dynamic> body) async {
    await ApiService.post(endpoint, body);
  }

  /// PUT (ubah)  ->  PUT {endpoint}/{id}
  Future<void> update(dynamic id, Map<String, dynamic> body) async {
    await ApiService.put('$endpoint/$id', body);
  }

  /// DELETE (hapus)  ->  DELETE {endpoint}/{id}
  Future<void> delete(dynamic id) async {
    await ApiService.delete('$endpoint/$id');
  }

  // Respons bisa berupa [ ... ] atau { "data": [ ... ] }.
  List<dynamic> _extractList(dynamic res) {
    if (res is List) return res;
    if (res is Map) {
      for (final key in ['data', 'items', 'results', 'rows']) {
        if (res[key] is List) return res[key] as List;
      }
    }
    return [];
  }

  // Respons bisa berupa { ... } atau { "data": { ... } }.
  Map<String, dynamic> _extractMap(dynamic res) {
    if (res is Map) {
      if (res['data'] is Map) {
        return Map<String, dynamic>.from(res['data'] as Map);
      }
      return Map<String, dynamic>.from(res);
    }
    throw ApiException('Format data detail tidak dikenali.');
  }
}
