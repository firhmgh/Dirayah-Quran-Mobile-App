import 'package:flutter/material.dart';

/// 🔹 Clean, reusable dropdown menu widget ala Radix UI
class DropdownMenu<T> extends StatelessWidget {
  final Widget child;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?)? onSelected;
  final bool enabled;

  const DropdownMenu({
    super.key,
    required this.child,
    required this.items,
    this.onSelected,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      enabled: enabled,
      onSelected: onSelected,
      itemBuilder: (context) => items,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 4,
      child: child,
    );
  }
}

/// 🔹 Single menu item
class DropdownMenuItem<T> extends PopupMenuEntry<T> {
  final T value;
  final Widget label;
  final Widget? shortcut;
  final bool enabled;
  final bool isDestructive;

  const DropdownMenuItem({super.key, 
    required this.value,
    required this.label,
    this.shortcut,
    this.enabled = true,
    this.isDestructive = false,
  });

  @override
  double get height => 40;

  @override
  bool represents(T? value) => this.value == value;

  @override
  State<StatefulWidget> createState() => _DropdownMenuItemState<T>();
}

class _DropdownMenuItemState<T> extends State<DropdownMenuItem<T>> {
  @override
  Widget build(BuildContext context) {
    final textStyle = widget.isDestructive
        ? const TextStyle(color: Colors.red)
        : Theme.of(context).textTheme.bodyMedium;

    return GestureDetector(
      onTap: widget.enabled
          ? () => Navigator.pop(context, widget.value)
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Expanded(child: DefaultTextStyle(style: textStyle!, child: widget.label)),
            if (widget.shortcut != null) widget.shortcut!,
          ],
        ),
      ),
    );
  }
}

/// 🔹 Checkbox Menu Item
class DropdownMenuCheckboxItem<T> extends StatefulWidget {
  final T value;
  final String label;
  final bool initialChecked;
  final void Function(bool)? onChanged;

  const DropdownMenuCheckboxItem({
    super.key,
    required this.value,
    required this.label,
    this.initialChecked = false,
    this.onChanged,
  });

  @override
  State<DropdownMenuCheckboxItem<T>> createState() => _DropdownMenuCheckboxItemState<T>();
}

class _DropdownMenuCheckboxItemState<T> extends State<DropdownMenuCheckboxItem<T>> {
  late bool checked;

  @override
  void initState() {
    super.initState();
    checked = widget.initialChecked;
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuItem<T>(
      value: widget.value,
      child: Row(
        children: [
          Checkbox(
            value: checked,
            onChanged: (v) {
              setState(() => checked = v ?? false);
              if (widget.onChanged != null) widget.onChanged!(checked);
            },
          ),
          Text(widget.label),
        ],
      ),
    );
  }
}

/// 🔹 Radio Menu Item
class DropdownMenuRadioItem<T> extends StatelessWidget {
  final T value;
  final String label;
  final T groupValue;
  final void Function(T?)? onChanged;

  const DropdownMenuRadioItem({
    super.key,
    required this.value,
    required this.label,
    required this.groupValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuItem<T>(
      value: value,
      child: Row(
        children: [
          Radio<T>(
            value: value,
            groupValue: groupValue,
            onChanged: onChanged,
          ),
          Text(label),
        ],
      ),
    );
  }
}
