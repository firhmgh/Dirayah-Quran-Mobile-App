import 'package:flutter/material.dart';

/// 📌 ContextMenu — komponen popup serbaguna seperti menu klik kanan.
/// Dapat digunakan untuk item biasa, checkbox, radio, sub menu, dan label.
class ContextMenu extends StatelessWidget {
  final Widget child;
  final List<ContextMenuEntry> items;

  const ContextMenu({
    super.key,
    required this.child,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      padding: EdgeInsets.zero,
      offset: const Offset(0, 40),
      elevation: 6,
      itemBuilder: (context) => items.map((e) => e.build(context)).toList(),
      child: child, // ✅ posisi child paling akhir
    );
  }
}

/// 🔹 Base class untuk setiap item menu
abstract class ContextMenuEntry {
  PopupMenuEntry<int> build(BuildContext context);
}

/// 🔹 Item menu biasa (klik aksi)
class ContextMenuItem extends ContextMenuEntry {
  final String label;
  final bool destructive;
  final VoidCallback? onTap;

  ContextMenuItem({
    required this.label,
    this.destructive = false,
    this.onTap,
  });

  @override
  PopupMenuEntry<int> build(BuildContext context) {
    return PopupMenuItem<int>(
      value: 0,
      onTap: onTap,
      child: Text(
        label,
        style: TextStyle(
          color: destructive ? Colors.red : null,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/// 🔹 Item menu dengan checkbox
class ContextMenuCheckboxItem extends ContextMenuEntry {
  final String label;
  final bool checked;
  final ValueChanged<bool>? onChanged;

  ContextMenuCheckboxItem({
    required this.label,
    required this.checked,
    this.onChanged,
  });

  @override
  PopupMenuEntry<int> build(BuildContext context) {
    return CheckedPopupMenuItem<int>(
      value: 0,
      checked: checked,
      child: Text(label),
      onTap: () => onChanged?.call(!checked),
    );
  }
}

/// 🔹 Item menu dengan radio (versi kompatibel Flutter >=3.22)
class ContextMenuRadioItem<T> extends ContextMenuEntry {
  final String label;
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;

  ContextMenuRadioItem({
    required this.label,
    required this.value,
    required this.groupValue,
    this.onChanged,
  });

  @override
  PopupMenuEntry<int> build(BuildContext context) {
    return PopupMenuItem<int>(
      value: 0,
      child: Row(
        children: [
          Radio<T>(
            value: value,
            groupValue: groupValue,
            onChanged: onChanged,
          ),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}

/// 🔹 Label tidak bisa diklik
class ContextMenuLabel extends ContextMenuEntry {
  final String label;

  ContextMenuLabel({required this.label});

  @override
  PopupMenuEntry<int> build(BuildContext context) {
    return const PopupMenuItem<int>(
      value: 0,
      enabled: false,
      child: DefaultTextStyle(
        style: TextStyle(fontWeight: FontWeight.bold),
        child: Text("Label"),
      ),
    );
  }
}

/// 🔹 Garis pemisah menu
class ContextMenuSeparator extends ContextMenuEntry {
  @override
  PopupMenuEntry<int> build(BuildContext context) {
    return const PopupMenuDivider(height: 1);
  }
}
