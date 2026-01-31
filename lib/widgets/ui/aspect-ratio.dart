import 'package:flutter/material.dart';
class AspectRatioWidget extends StatelessWidget {
  /// Rasio lebar:tinggi. Contoh: 16/9 atau 1 (square)
  final double aspectRatio;

  /// Child widget yang ingin ditampilkan dengan rasio tertentu
  final Widget child;

  const AspectRatioWidget({
    super.key,
    required this.aspectRatio,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: child,
      ),
    );
  }
}
