import 'package:flutter/material.dart';

/// Clean, reusable Navigation Menu ala Radix UI
/// Bisa digunakan sebagai menu dropdown / navigation bar di Flutter
class NavigationMenu extends StatefulWidget {
  final List<NavigationMenuItemData> items;
  final Color backgroundColor;
  final Color highlightColor;
  final bool showIndicator;

  const NavigationMenu({
    super.key,
    required this.items,
    this.backgroundColor = Colors.white,
    this.highlightColor = const Color(0xFF009688),
    this.showIndicator = true,
  });

  @override
  State<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends State<NavigationMenu> {
  int? _activeIndex;

  void _toggleMenu(int index) {
    setState(() {
      if (_activeIndex == index) {
        _activeIndex = null;
      } else {
        _activeIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: widget.backgroundColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(widget.items.length, (index) {
          final item = widget.items[index];
          final isActive = _activeIndex == index;

          return GestureDetector(
            onTap: () {
              _toggleMenu(index);
              item.onTap?.call();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      item.icon,
                      if (item.label != null) ...[
                        const SizedBox(width: 4),
                        Text(
                          item.label!,
                          style: TextStyle(
                            color: isActive ? widget.highlightColor : Colors.grey[700],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (widget.showIndicator)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(top: 4),
                      height: 3,
                      width: isActive ? 20 : 0,
                      decoration: BoxDecoration(
                        color: widget.highlightColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Data model untuk NavigationMenuItem
class NavigationMenuItemData {
  final Widget icon;
  final String? label;
  final VoidCallback? onTap;

  NavigationMenuItemData({required this.icon, this.label, this.onTap});
}
