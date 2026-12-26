// ============================================================
// net_image.dart  -  GAMBAR DARI URL (Image.network + fallback)
// PEMILIK: ANGGOTA 4
// ============================================================
import 'package:flutter/material.dart';

class NetImage extends StatelessWidget {
  final String? url;
  final BoxFit fit;

  const NetImage({super.key, this.url, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      color: Colors.grey.shade200,
      child: const Center(child: Icon(Icons.image_not_supported_outlined)),
    );
    if (url == null || url!.isEmpty) return placeholder;
    return Image.network(
      url!,
      fit: fit,
      errorBuilder: (_, __, ___) => placeholder,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }
}
