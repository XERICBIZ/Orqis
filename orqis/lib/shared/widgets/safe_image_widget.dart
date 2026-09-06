import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:io' as io;

/// A cross-platform image viewer that safely handles:
/// 1. Asset images ('assets/...')
/// 2. Web blob URLs, data URIs, and network URLs
/// 3. Native local files ('/path/to/...')
class SafeImageWidget extends StatelessWidget {
  final String imagePath;
  final BoxFit fit;
  final Widget? errorWidget;

  const SafeImageWidget({
    super.key,
    required this.imagePath,
    this.fit = BoxFit.cover,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = errorWidget ??
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.broken_image_rounded, size: 40, color: Colors.grey.shade400),
              const SizedBox(height: 8),
              Text('Unable to load image', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
            ],
          ),
        );

    if (imagePath.isEmpty) return fallback;

    if (imagePath.startsWith('assets/')) {
      return Image.asset(
        imagePath,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }

    if (kIsWeb ||
        imagePath.startsWith('http://') ||
        imagePath.startsWith('https://') ||
        imagePath.startsWith('blob:') ||
        imagePath.startsWith('data:')) {
      return Image.network(
        imagePath,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }

    // Native file system
    try {
      return Image.file(
        io.File(imagePath),
        fit: fit,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    } catch (_) {
      return fallback;
    }
  }
}
