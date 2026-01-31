import 'package:flutter/material.dart';

/// Custom ScrollArea Widget
/// Mirip dengan Radix UI ScrollArea di React
class ScrollArea extends StatelessWidget {
  final Widget child;
  final Axis scrollDirection;
  final bool showScrollbar;

  const ScrollArea({
    super.key,
    required this.child,
    this.scrollDirection = Axis.vertical,
    this.showScrollbar = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget scrollView = SingleChildScrollView(
      scrollDirection: scrollDirection,
      child: child,
    );

    if (showScrollbar) {
      return ScrollConfiguration(
        behavior: const _NoGlowScrollBehavior(),
        child: Scrollbar(
          thumbVisibility: true,
          child: scrollView,
        ),
      );
    }

    return ScrollConfiguration(
      behavior: const _NoGlowScrollBehavior(),
      child: scrollView,
    );
  }
}

/// Custom ScrollBehavior untuk menghilangkan efek glow default di Android
class _NoGlowScrollBehavior extends ScrollBehavior {
  const _NoGlowScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}

/// Optional: ScrollBar Thumb yang bisa dikustomisasi
class ScrollAreaScrollbar extends StatelessWidget {
  final Widget child;
  final Axis orientation;
  final double thickness;
  final Radius radius;
  final Color thumbColor;

  const ScrollAreaScrollbar({
    super.key,
    required this.child,
    this.orientation = Axis.vertical,
    this.thickness = 6.0,
    this.radius = const Radius.circular(10),
    this.thumbColor = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      trackVisibility: false,
      thickness: thickness,
      radius: radius,
      child: child,
    );
  }
}
