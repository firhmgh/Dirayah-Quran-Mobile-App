import 'package:flutter/material.dart';

/// Widget ImageWithFallback
/// Menampilkan gambar dari [imageUrl], dan jika gagal, menampilkan fallback image.
class ImageWithFallback extends StatefulWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const ImageWithFallback({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  State<ImageWithFallback> createState() => _ImageWithFallbackState();
}

class _ImageWithFallbackState extends State<ImageWithFallback> {
  bool _hasError = false;

  static const String _fallbackImage = 'assets/images/fallback.png';

  @override
  Widget build(BuildContext context) {
    final imageWidget = _hasError
        ? Image.asset(
            _fallbackImage,
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
          )
        : Image.network(
            widget.imageUrl,
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              setState(() => _hasError = true);
              return Image.asset(
                _fallbackImage,
                width: widget.width,
                height: widget.height,
                fit: widget.fit,
              );
            },
          );

    return widget.borderRadius != null
        ? ClipRRect(
            borderRadius: widget.borderRadius!,
            child: imageWidget,
          )
        : imageWidget;
  }
}
