import 'package:flutter/material.dart';

/// Variant untuk toggle (bisa ditambah sesuai kebutuhan)
enum ToggleVariant { filled, outline }

/// Size toggle
enum ToggleSize { small, medium, large }

/// ToggleGroup widget — menampung beberapa ToggleGroupItem
class ToggleGroup extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final ToggleVariant variant;
  final ToggleSize size;

  const ToggleGroup({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    this.variant = ToggleVariant.outline,
    this.size = ToggleSize.medium,
  });

  @override
  Widget build(BuildContext context) {
    // Map size ke dimensi
    double height;
    double fontSize;
    switch (size) {
      case ToggleSize.small:
        height = 30;
        fontSize = 12;
        break;
      case ToggleSize.medium:
        height = 40;
        fontSize = 14;
        break;
      case ToggleSize.large:
        height = 50;
        fontSize = 16;
        break;
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: variant == ToggleVariant.outline
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                )
              ]
            : null,
      ),
      child: ToggleButtons(
        borderRadius: BorderRadius.circular(8),
        isSelected: List.generate(items.length, (index) => index == selectedIndex),
        onPressed: onChanged,
        borderColor: variant == ToggleVariant.outline ? Colors.grey.shade300 : Colors.transparent,
        selectedBorderColor: variant == ToggleVariant.outline ? Colors.teal : Colors.transparent,
        fillColor: variant == ToggleVariant.filled ? Colors.teal : Colors.transparent,
        selectedColor: variant == ToggleVariant.filled ? Colors.white : Colors.teal,
        color: Colors.grey[600],
        constraints: BoxConstraints(
          minHeight: height,
          minWidth: 60,
        ),
        children: items
            .map((e) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    e,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }
}
