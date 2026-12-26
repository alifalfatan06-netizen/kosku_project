// ============================================================
// resource_detail_screen.dart  -  HALAMAN DETAIL GENERIK
// PEMILIK: ANGGOTA 4
// GET detail ({endpoint}/{id}) dengan loading & tombol coba lagi.
// ============================================================
import 'package:flutter/material.dart';

import '../../models/base_model.dart';
import '../../services/api_service.dart';
import '../../services/crud_service.dart';
import '../../utils/field_def.dart';
import '../../widgets/net_image.dart';
import '../../widgets/state_views.dart';

class ResourceDetailScreen<T extends BaseModel> extends StatefulWidget {
  final String title;
  final CrudService<T> service;
  final List<FieldDef> fields;
  final dynamic id;
  final String Function(T item) titleOf;

  const ResourceDetailScreen({
    super.key,
    required this.title,
    required this.service,
    required this.fields,
    required this.id,
    required this.titleOf,
  });

  @override
  State<ResourceDetailScreen<T>> createState() => _ResourceDetailScreenState<T>();
}

class _ResourceDetailScreenState<T extends BaseModel>
    extends State<ResourceDetailScreen<T>> {
  T? _item;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await widget.service.getById(widget.id);
      if (mounted) setState(() => _item = data);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _body() {
    if (_loading) return const LoadingView();
    if (_error != null) return ErrorView(message: _error!, onRetry: _load);
    final json = _item!.toJson();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final f in widget.fields)
          if (f.type == FieldType.imageUrl)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: NetImage(url: json[f.key]?.toString()),
                ),
              ),
            )
          else
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(f.label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              subtitle: Text(
                json[f.key]?.toString().isNotEmpty == true ? json[f.key].toString() : '-',
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_item != null ? widget.titleOf(_item!) : 'Detail ${widget.title}'),
      ),
      body: _body(),
    );
  }
}
