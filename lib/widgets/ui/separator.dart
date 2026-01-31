import 'package:flutter/material.dart';

/// Separator — clean, reusable horizontal or vertical line
class Separator extends StatelessWidget {
  /// Axis.horizontal atau Axis.vertical
  final Axis orientation;

  /// Ketebalan garis
  final double thickness;

  /// Warna garis, default mengikuti Theme
  final Color? color;

  /// Lebar / tinggi garis (jika horizontal/vertical)
  final double? length;

  const Separator({
    super.key,
    this.orientation = Axis.horizontal,
    this.thickness = 1.0,
    this.color,
    this.length,
  });

  @override
  Widget build(BuildContext context) {
    final lineColor = color ?? Theme.of(context).dividerColor;

    return orientation == Axis.horizontal
        ? Container(
            width: length ?? double.infinity,
            height: thickness,
            color: lineColor,
          )
        : Container(
            width: thickness,
            height: length ?? double.infinity,
            color: lineColor,
          );
  }
}
