// ============================================================
// resource_list_screen.dart  -  HALAMAN DAFTAR GENERIK
// PEMILIK: ANGGOTA 2
// Dipakai ulang oleh 12 resource. Sudah berisi:
//  - ListView.builder / GridView.builder (data dari API)
//  - loading, pesan gagal + tombol coba lagi
//  - pull-to-refresh & pencarian (nilai tambah)
//  - tombol tambah, menu ubah/hapus, AlertDialog konfirmasi hapus
//  - SnackBar hasil hapus, navigasi ke detail & form
// ============================================================
import 'package:flutter/material.dart';

import '../../models/base_model.dart';
import '../../services/api_service.dart';
import '../../services/crud_service.dart';
import '../../utils/dialogs.dart';
import '../../utils/field_def.dart';
import '../../widgets/net_image.dart';
import '../../widgets/state_views.dart';
import 'resource_detail_screen.dart';
import 'resource_form_screen.dart';

class ResourceListScreen<T extends BaseModel> extends StatefulWidget {
  final String title;
  final CrudService<T> service;
  final List<FieldDef> fields;
  final String Function(T item) titleOf;
  final String Function(T item) subtitleOf;
  final String? Function(T item)? imageOf;
  final bool isGrid;

  const ResourceListScreen({
    super.key,
    required this.title,
    required this.service,
    required this.fields,
    required this.titleOf,
    required this.subtitleOf,
    this.imageOf,
    this.isGrid = false,
  });

  @override
  State<ResourceListScreen<T>> createState() => _ResourceListScreenState<T>();
}

class _ResourceListScreenState<T extends BaseModel>
    extends State<ResourceListScreen<T>> {
  List<T> _items = [];
  bool _loading = true;
  String? _error;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  // GET daftar dari API. silent=true dipakai saat pull-to-refresh.
  Future<void> _load({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final data = await widget.service.getAll();
      if (!mounted) return;
      setState(() {
        _items = data;
        _error = null;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      if (silent) {
        showSnack(context, e.message, isError: true);
      } else {
        setState(() => _error = e.message);
      }
    } catch (e) {
      if (!mounted) return;
      final message = 'Terjadi kesalahan: $e';
      if (silent) {
        showSnack(context, message, isError: true);
      } else {
        setState(() => _error = message);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<T> get _filtered {
    final q = _query.toLowerCase();
    if (q.isEmpty) return _items;
    return _items
        .where((e) =>
            widget.titleOf(e).toLowerCase().contains(q) ||
            widget.subtitleOf(e).toLowerCase().contains(q))
        .toList();
  }

  // Navigasi ke form tambah (item == null) atau ubah (item != null).
  Future<void> _openForm([T? item]) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ResourceFormScreen<T>(
          title: widget.title,
          service: widget.service,
          fields: widget.fields,
          item: item,
        ),
      ),
    );
    if (saved == true) _load(silent: true);
  }

  // Navigasi ke detail: mengirim id ke halaman berikutnya.
  void _openDetail(T item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResourceDetailScreen<T>(
          title: widget.title,
          service: widget.service,
          fields: widget.fields,
          id: item.id,
          titleOf: widget.titleOf,
        ),
      ),
    );
  }

  // DELETE: konfirmasi dulu dengan AlertDialog, hasilnya lewat SnackBar.
  Future<void> _delete(T item) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Hapus data',
      message: 'Yakin ingin menghapus "${widget.titleOf(item)}"?',
      confirmText: 'Hapus',
    );
    if (!yes) return;
    try {
      await widget.service.delete(item.id);
      if (!mounted) return;
      showSnack(context, 'Data berhasil dihapus');
      _load(silent: true);
    } on ApiException catch (e) {
      if (mounted) showSnack(context, e.message, isError: true);
    } catch (e) {
      if (mounted) showSnack(context, 'Terjadi kesalahan: $e', isError: true);
    }
  }

  Widget _menu(T item) {
    return PopupMenuButton<String>(
      onSelected: (v) => v == 'edit' ? _openForm(item) : _delete(item),
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'edit', child: Text('Ubah')),
        PopupMenuItem(value: 'delete', child: Text('Hapus')),
      ],
    );
  }

  Widget _listItem(T item) {
    final img = widget.imageOf?.call(item);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        onTap: () => _openDetail(item),
        leading: widget.imageOf == null
            ? const CircleAvatar(child: Icon(Icons.description_outlined))
            : ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(width: 56, height: 56, child: NetImage(url: img)),
              ),
        title: Text(widget.titleOf(item), maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(widget.subtitleOf(item), maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: _menu(item),
      ),
    );
  }

  Widget _gridItem(T item) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openDetail(item),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: NetImage(url: widget.imageOf?.call(item)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.titleOf(item),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(widget.subtitleOf(item),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  _menu(item),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body() {
    if (_loading) return const LoadingView();
    if (_error != null) return ErrorView(message: _error!, onRetry: _load);
    final data = _filtered;
    if (data.isEmpty) {
      return EmptyView(
        message: _query.isEmpty ? 'Belum ada data.' : 'Data tidak ditemukan.',
      );
    }
    return RefreshIndicator(
      onRefresh: () => _load(silent: true),
      child: widget.isGrid
          ? GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: data.length,
              itemBuilder: (_, i) => _gridItem(data[i]),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: data.length,
              itemBuilder: (_, i) => _listItem(data[i]),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah ${widget.title}',
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari ${widget.title}...',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(child: _body()),
        ],
      ),
    );
  }
}