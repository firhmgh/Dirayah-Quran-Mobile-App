import 'package:flutter/material.dart';

/// Model menu item untuk context menu
class ContextMenuItemModel {
  final String label;
  final IconData? icon;
  final bool isDestructive;
  final bool isChecked;
  final void Function()? onTap;

  ContextMenuItemModel({
    required this.label,
    this.icon,
    this.onTap,
    this.isDestructive = false,
    this.isChecked = false,
  });
}

/// ContextMenu widget utama
class ContextMenu extends StatelessWidget {
  final Widget child;
  final List<ContextMenuItemModel> items;

  const ContextMenu({super.key, required this.child, required this.items});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onSecondaryTapDown: (details) async {
        final selected = await showMenu<int>(
          context: context,
          position: RelativeRect.fromRect(
            details.globalPosition & const Size(40, 40),
            Offset.zero & MediaQuery.of(context).size,
          ),
          items: items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return PopupMenuItem<int>(
              value: index,
              enabled: !item.isChecked,
              child: Row(
                children: [
                  if (item.icon != null)
                    Icon(item.icon,
                        size: 18,
                        color: item.isDestructive
                            ? Colors.red
                            : Colors.black87),
                  if (item.icon != null) const SizedBox(width: 8),
                  Text(
                    item.label,
                    style: TextStyle(
                        color: item.isDestructive ? Colors.red : null),
                  ),
                  if (item.isChecked) const Spacer(),
                  if (item.isChecked) const Icon(Icons.check, size: 18),
                ],
              ),
            );
          }).toList(),
        );

        if (selected != null) {
          items[selected].onTap?.call();
        }
      },
      child: child,
    );
  }
}
