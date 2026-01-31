import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
class Avatar extends StatelessWidget {
  final String? imageUrl;
  final String? fallbackText;
  final double size;
  final Color? backgroundColor;
  final Color? textColor;
  final BoxFit fit;

  const Avatar({
    super.key,
    this.imageUrl,
    this.fallbackText,
    this.size = 40,
    this.backgroundColor,
    this.textColor,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.colorScheme.surfaceContainerHighest;
    final txtColor = textColor ?? theme.colorScheme.onSurface;

    return ClipOval(
      child: Container(
        width: size,
        height: size,
        color: bgColor,
        child: _buildAvatarContent(txtColor),
      ),
    );
  }

  Widget _buildAvatarContent(Color txtColor) {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: imageUrl!,
        fit: fit,
        errorWidget: (context, url, error) =>
            _buildFallback(txtColor, Icons.person),
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(strokeWidth: 1.5),
        ),
      );
    }
    return _buildFallback(txtColor, Icons.person);
  }

  Widget _buildFallback(Color txtColor, IconData icon) {
    if (fallbackText != null && fallbackText!.isNotEmpty) {
      return Center(
        child: Text(
          fallbackText!,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: size * 0.4,
            color: txtColor,
          ),
        ),
      );
    }
    return Icon(icon, color: txtColor.withOpacity(0.8), size: size * 0.6);
  }
}
