import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Skeleton widget — Placeholder loading UI
/// Mirip dengan React Skeleton + Tailwind bg-accent animate-pulse
class Skeleton extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const Skeleton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? 16.0,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
        borderRadius: borderRadius ?? BorderRadius.circular(8.0),
      ),
    ).animate(
      onPlay: (controller) => controller.repeat(reverse: true),
    ).fadeIn(
      duration: 600.ms,
    ).shimmer(duration: 800.ms); // efek shimmer / pulse
  }
}
