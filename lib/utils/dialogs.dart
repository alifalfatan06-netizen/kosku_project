// ============================================================
// dialogs.dart  -  ALERT DIALOG & SNACKBAR
// PEMILIK: ANGGOTA 3
// Memenuhi syarat "Alert": AlertDialog (konfirmasi) + SnackBar (umpan balik).
// ============================================================
import 'package:flutter/material.dart';

/// AlertDialog konfirmasi. Mengembalikan true jika pengguna menekan "Ya".
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmText = 'Ya',
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirmText),
        ),
      ],
    ),
  );
  return result == true;
}

/// SnackBar umpan balik (hasil tambah/ubah/hapus, login gagal, error jaringan).
void showSnack(BuildContext context, String message, {bool isError = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : null,
      ),
    );
}
