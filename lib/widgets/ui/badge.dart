import 'package:flutter/material.dart';
import 'utils.dart';

/// Variasi badge yang tersedia
enum BadgeVariant { 
  defaultStyle, 
  secondary, 
  destructive, 
  outline 
}

class Badge extends StatelessWidget {
  final String text;
  final BadgeVariant variant;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final IconData? icon;
  final Color? customColor;
  final VoidCallback? onTap;

  const Badge({
    super.key,
    required this.text,
    this.variant = BadgeVariant.defaultStyle,
    this.textStyle,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.borderRadius = 6,
    this.icon,
    this.customColor,
    this.onTap,
  });

  /// Mendapatkan style badge berdasarkan varian
  Map<String, dynamic> _variantStyle(BuildContext context) {
    final theme = Theme.of(context);
    switch (variant) {
      case BadgeVariant.secondary:
        return {
          'bg': theme.colorScheme.secondaryContainer,
          'text': theme.colorScheme.onSecondaryContainer,
          'border': Colors.transparent,
        };
      case BadgeVariant.destructive:
        return {
          'bg': Colors.red.shade600,
          'text': Colors.white,
          'border': Colors.transparent,
        };
      case BadgeVariant.outline:
        return {
          'bg': Colors.transparent,
          'text': theme.colorScheme.onSurface,
          'border': theme.colorScheme.outline,
        };
      default:
        return {
          'bg': theme.colorScheme.primary,
          'text': theme.colorScheme.onPrimary,
          'border': Colors.transparent,
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = _variantStyle(context);
    final bgColor = customColor ?? style['bg'] as Color;
    final textColor = style['text'] as Color;
    final borderColor = style['border'] as Color;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: padding,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: textColor),
              const SizedBox(width: 4),
            ],
            Text(
              text,
              style: mergeTextStyles([
                TextStyle(
                  color: textColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                textStyle,
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
