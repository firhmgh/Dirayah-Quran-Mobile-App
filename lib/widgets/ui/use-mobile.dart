import 'package:flutter/material.dart';

/// MOBILE_BREAKPOINT
const double kMobileBreakpoint = 768.0;

/// Helper class untuk mendeteksi apakah device mobile
class UseMobile {
  /// Cek jika layar termasuk mobile berdasarkan width
  static bool isMobile(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width < kMobileBreakpoint;
  }
}

/// Widget wrapper untuk listen perubahan ukuran layar
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, bool isMobile) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    final isMobile = UseMobile.isMobile(context);
    return builder(context, isMobile);
  }
}
