import 'package:flutter/material.dart';

/// Fungsi utilitas untuk menggabungkan class-style seperti di React `cn`
EdgeInsetsGeometry _mergePadding(EdgeInsetsGeometry? padding) {
  return padding ?? EdgeInsets.zero;
}

/// =======================
/// Main Card Widget
/// =======================
class AppCard extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final ShapeBorder? shape;
  final List<BoxShadow>? boxShadow;

  const AppCard({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.color,
    this.shape,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.zero,
      padding: padding ?? const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).cardColor,
        borderRadius:
            shape is RoundedRectangleBorder
                ? (shape as RoundedRectangleBorder).borderRadius
                : BorderRadius.circular(16),
        boxShadow:
            boxShadow ??
            [
              const BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
      ),
      child: child ?? const SizedBox.shrink(),
    );
  }
}

/// =======================
/// Card Header
/// =======================
class CardHeader extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;

  const CardHeader({super.key, this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.fromLTRB(24, 24, 24, 12),
      child: child,
    );
  }
}

/// =======================
/// Card Title
/// =======================
class CardTitle extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const CardTitle({super.key, required this.text, this.style});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style:
          style ??
          Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

/// =======================
/// Card Description
/// =======================
class CardDescription extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const CardDescription({super.key, required this.text, this.style});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style:
          style ??
          Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
    );
  }
}

/// =======================
/// Card Action
/// =======================
class CardAction extends StatelessWidget {
  final Widget child;

  const CardAction({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Align(alignment: Alignment.topRight, child: child);
  }
}

/// =======================
/// Card Content
/// =======================
class CardContent extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const CardContent({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
      child: child,
    );
  }
}

/// =======================
/// Card Footer
/// =======================
class CardFooter extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const CardFooter({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.fromLTRB(24, 12, 24, 24),
      child: child,
    );
  }
}
