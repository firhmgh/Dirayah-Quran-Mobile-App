import 'package:flutter/material.dart';

class Label extends StatelessWidget {
  /// Teks utama label.
  final String text;

  /// Opsional: ikon kecil di sebelah kiri teks.
  final IconData? icon;

  /// Menandakan apakah label dalam keadaan disabled.
  final bool disabled;

  /// Callback ketika label ditekan (jika tidak disabled).
  final VoidCallback? onTap;

  /// Warna teks khusus (override warna default tema).
  final Color? color;

  /// Ukuran font (default mengikuti textTheme.bodyMedium).
  final double? fontSize;

  /// Font weight (default medium).
  final FontWeight? fontWeight;

  /// Jarak antar elemen horizontal (misal teks & ikon).
  final double spacing;

  const Label({
    super.key,
    required this.text,
    this.icon,
    this.disabled = false,
    this.onTap,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.spacing = 6,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // Warna teks default dari tema
    final textColor =
        color ??
        (disabled
            ? Theme.of(context).disabledColor.withValues(alpha: 0.5)
            : textTheme.bodyMedium?.color ?? Colors.black);

    final labelStyle = textTheme.bodyMedium?.copyWith(
      color: textColor,
      fontSize: fontSize ?? textTheme.bodyMedium?.fontSize,
      fontWeight: fontWeight ?? FontWeight.w500,
      height: 1.2,
    );

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16, color: textColor),
          SizedBox(width: spacing),
        ],
        Flexible(
          child: Text(text, style: labelStyle, overflow: TextOverflow.ellipsis),
        ),
      ],
    );

    return GestureDetector(
      onTap: disabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Opacity(opacity: disabled ? 0.6 : 1.0, child: content),
    );
  }
}
