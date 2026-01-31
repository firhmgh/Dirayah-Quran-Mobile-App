import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Model dropdown item
class SelectItemModel<T> {
  final String label;
  final T value;

  SelectItemModel({required this.label, required this.value});
}

/// Generic Select Widget
class Select<T> extends StatelessWidget {
  final T? value;
  final List<SelectItemModel<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? hint;
  final bool isExpanded;

  const Select({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
    this.hint,
    this.isExpanded = true,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      isExpanded: isExpanded,
      decoration: InputDecoration(
        hintText: hint ?? 'Pilih...',
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      icon: const Icon(LucideIcons.chevronDown, size: 20),
      items: items.map((item) {
        return DropdownMenuItem<T>(
          value: item.value,
          child: Row(
            children: [
              Expanded(child: Text(item.label)),
              if (value == item.value)
                const Icon(LucideIcons.check, size: 18, color: Colors.teal),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
