import 'package:flutter/material.dart';

/// Custom Tooltip Provider (opsional untuk global settings)
class TooltipProvider extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const TooltipProvider({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    // Bisa digunakan untuk future global configs
    return child;
  }
}

/// Tooltip Trigger — Widget pembungkus untuk menampilkan tooltip
class TooltipTrigger extends StatelessWidget {
  final Widget child;
  final String message;
  final double verticalOffset;

  const TooltipTrigger({
    super.key,
    required this.child,
    required this.message,
    this.verticalOffset = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      waitDuration: Duration.zero,
      showDuration: const Duration(seconds: 2),
      verticalOffset: verticalOffset,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(6),
      ),
      textStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
      ),
      child: child,
    );
  }
}

/// Tooltip Content (kustomisasi animasi & style)
class TooltipContent extends StatelessWidget {
  final Widget child;
  final String message;

  const TooltipContent({
    super.key,
    required this.child,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return TooltipTrigger(
      message: message,
      child: child,
    );
  }
}

/// Shortcut untuk penggunaan Tooltip global
class AppTooltip extends StatelessWidget {
  final Widget child;
  final String message;

  const AppTooltip({
    super.key,
    required this.child,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return TooltipProvider(
      child: TooltipContent(
        message: message,
        child: child,
      ),
    );
  }
}
