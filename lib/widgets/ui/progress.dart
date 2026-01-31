import 'package:flutter/material.dart';
// Opsional: jika kamu punya warna utama di sini

/// Custom Progress Bar
/// [value] harus 0.0 - 1.0
/// [height] tinggi progress bar, default 8
/// [backgroundColor] warna track
/// [progressColor] warna progress indicator
class ProgressBar extends StatelessWidget {
  final double value;
  final double height;
  final Color? backgroundColor;
  final Color? progressColor;
  final BorderRadius? borderRadius;

  const ProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.backgroundColor,
    this.progressColor,
    this.borderRadius,
  }) : assert(value >= 0.0 && value <= 1.0, 'Value must be between 0.0 and 1.0');

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? Colors.teal.withOpacity(0.2);
    final fgColor = progressColor ?? Colors.teal;

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(height / 2),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth * value;

          return Stack(
            children: [
              // Track
              Container(
                width: constraints.maxWidth,
                height: height,
                color: bgColor,
              ),
              // Indicator
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: width,
                height: height,
                color: fgColor,
              ),
            ],
          );
        },
      ),
    );
  }
}
