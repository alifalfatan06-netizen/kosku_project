// ============================================================
// resource_form_screen.dart  -  FORM TAMBAH / UBAH GENERIK
// PEMILIK: ANGGOTA 3
// item == null -> POST (tambah);  item != null -> PUT (ubah).
// Berisi validasi form, indikator loading, dan SnackBar hasil.
// ============================================================
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/base_model.dart';
import '../../services/api_service.dart';
import '../../services/crud_service.dart';
import '../../utils/dialogs.dart';
import '../../utils/field_def.dart';
import '../../widgets/net_image.dart';

class ResourceFormScreen<T extends BaseModel> extends StatefulWidget {
  final String title;
  final CrudService<T> service;
  final List<FieldDef> fields;
  final T? item;

  const ResourceFormScreen({
    super.key,
    required this.title,
    required this.service,
    required this.fields,
    this.item,
  });

  @override
  State<ResourceFormScreen<T>> createState() => _ResourceFormScreenState<T>();
}

class _ResourceFormScreenState<T extends BaseModel>
    extends State<ResourceFormScreen<T>> {
  final _formKey = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _ctrls;
  XFile? _selectedImage;
  Uint8List? _selectedImageBytes;
  bool _saving = false;

  bool get _isEdit => widget.item != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.item?.toJson() ?? <String, dynamic>{};
    _ctrls = {
      for (final f in widget.fields)
        f.key: TextEditingController(text: initial[f.key]?.toString() ?? ''),
    };
  }

  @override
  void dispose() {
    for (final c in _ctrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final body = <String, dynamic>{
      for (final f in widget.fields)
        f.key: f.type == FieldType.number
            ? (num.tryParse(_ctrls[f.key]!.text.trim()) ?? 0)
            : _ctrls[f.key]!.text.trim(),
    };

    try {
      if (_selectedImage != null) {
        final imageField = widget.fields.firstWhere(
          (f) => f.type == FieldType.imageUrl,
        );
        body[imageField.key] = await ApiService.uploadRoomPhoto(
          _selectedImageBytes!,
          _selectedImage!.name,
        );
      }
      if (_isEdit) {
        await widget.service.update(widget.item!.id, body); // PUT
      } else {
        await widget.service.create(body); // POST
      }
      if (!mounted) return;
      showSnack(
        context,
        _isEdit ? 'Data berhasil diubah' : 'Data berhasil ditambahkan',
      );
      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) showSnack(context, e.message, isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pickImage(FormFieldState<String> fieldState) async {
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (image == null) return;

      final bytes = await image.readAsBytes();
      if (!mounted) return;
      fieldState.didChange(image.name);
      setState(() {
        _selectedImage = image;
        _selectedImageBytes = bytes;
      });
    } catch (e) {
      if (mounted) {
        showSnack(context, 'Gagal memilih foto: $e', isError: true);
      }
    }
  }

  Widget _imageField(FieldDef field) {
    final existingUrl = _ctrls[field.key]!.text.trim();
    return FormField<String>(
      initialValue: existingUrl,
      validator: (_) {
        if (field.required && _selectedImage == null && existingUrl.isEmpty) {
          return '${field.label} wajib diisi';
        }
        return null;
      },
      builder: (fieldState) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_selectedImageBytes != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(
                _selectedImageBytes!,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
            )
          else if (existingUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: double.infinity,
                height: 180,
                child: NetImage(url: existingUrl),
              ),
            ),
          OutlinedButton.icon(
            onPressed: _saving ? null : () => _pickImage(fieldState),
            icon: const Icon(Icons.photo_library_outlined),
            label: Text(
              _selectedImage != null || existingUrl.isNotEmpty
                  ? 'Ganti Foto'
                  : 'Pilih Foto',
            ),
          ),
          if (fieldState.errorText != null)
            Padding(
              padding: const EdgeInsets.only(left: 12, top: 4),
              child: Text(
                fieldState.errorText!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${_isEdit ? 'Ubah' : 'Tambah'} ${widget.title}'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final f in widget.fields)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: f.type == FieldType.imageUrl
                    ? _imageField(f)
                    : TextFormField(
                        controller: _ctrls[f.key],
                        maxLines: f.type == FieldType.multiline ? 4 : 1,
                        keyboardType: f.type == FieldType.number
                            ? TextInputType.number
                            : (f.type == FieldType.multiline
                                  ? TextInputType.multiline
                                  : TextInputType.text),
                        decoration: InputDecoration(
                          labelText: f.label,
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) {
                          final t = (v ?? '').trim();
                          if (f.required && t.isEmpty) {
                            return '${f.label} wajib diisi';
                          }
                          if (f.type == FieldType.number &&
                              t.isNotEmpty &&
                              num.tryParse(t) == null) {
                            return '${f.label} harus berupa angka';
                          }
                          return null;
                        },
                      ),
              ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _saving ? null : _submit,
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_isEdit ? 'Simpan Perubahan' : 'Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
