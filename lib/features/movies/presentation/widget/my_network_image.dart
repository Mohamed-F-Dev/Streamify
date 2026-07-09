import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class Mynetworkimage extends StatelessWidget {
  final BoxFit fit;
  const Mynetworkimage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
  });

  final String imageUrl;
  bool _isValidNetworkUrl(final String? url) {
    if (url == null || url.trim().isEmpty) return false;
    return url.startsWith('http') || url.startsWith('https');
  }

  @override
  Widget build(final BuildContext context) {
    if (!_isValidNetworkUrl(imageUrl)) {
      return const Icon(Icons.error, color: Colors.red);
    }
    return CachedNetworkImage(
      imageUrl: imageUrl.trim(),
      fit: fit,
      placeholder: (final context, final url) => Shimmer.fromColors(
        baseColor: const Color.fromARGB(255, 39, 38, 38),
        highlightColor: const Color.fromARGB(255, 34, 32, 32),

        child: Container(decoration: const BoxDecoration(color: Colors.black)),
      ),
      errorWidget: (final context, final url, final error) {
        return const Icon(Icons.error, color: Colors.red);
      },
    );
  }
}
