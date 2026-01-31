import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Menubar Root Widget
class Menubar extends StatelessWidget {
  final List<Widget> children;
  final Color backgroundColor;
  final double height;

  const Menubar({
    super.key,
    required this.children,
    this.backgroundColor = Colors.white,
    this.height = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: children,
      ),
    );
  }
}

/// Menubar Item (clickable)
class MenubarItem extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback? onPressed;
  final bool isActive;

  const MenubarItem({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? Colors.teal : Colors.grey.shade600;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: isActive
            ? BoxDecoration(
                color: Colors.teal.withOpacity(0.15),
                borderRadius: BorderRadius.circular(6),
              )
            : null,
        child: Row(
          children: [
            IconTheme(
              data: IconThemeData(color: color, size: 18),
              child: icon,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: color,
              ),
            ),
          ],
        ),
      ).animate().fade(duration: 200.ms), // animasi masuk
    );
  }
}

/// Menubar Separator
class MenubarSeparator extends StatelessWidget {
  final double width;
  final Color color;

  const MenubarSeparator({super.key, this.width = 1, this.color = Colors.grey});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: color,
    );
  }
}
