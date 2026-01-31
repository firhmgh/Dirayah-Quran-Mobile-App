import 'package:flutter/material.dart';

/// RadioGroup — Container untuk sekumpulan RadioGroupItem
class RadioGroup<T> extends StatelessWidget {
  final T value;
  final ValueChanged<T?> onChanged;
  final List<Widget> children;
  final Axis direction;
  final double spacing;

  const RadioGroup({
    super.key,
    required this.value,
    required this.onChanged,
    required this.children,
    this.direction = Axis.vertical,
    this.spacing = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return direction == Axis.vertical
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _addSpacing(children),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: _addSpacing(children),
          );
  }

  List<Widget> _addSpacing(List<Widget> widgets) {
    final spaced = <Widget>[];
    for (var i = 0; i < widgets.length; i++) {
      spaced.add(widgets[i]);
      if (i != widgets.length - 1) {
        spaced.add(SizedBox(
          width: direction == Axis.horizontal ? spacing : 0,
          height: direction == Axis.vertical ? spacing : 0,
        ));
      }
    }
    return spaced;
  }
}

/// RadioGroupItem — Item radio custom
class RadioGroupItem<T> extends StatelessWidget {
  final T value;
  final T groupValue;
  final ValueChanged<T?> onChanged;
  final String? label;

  const RadioGroupItem({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Circle icon menyerupai Radix UI
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? const Color(0xFF009688) : Colors.grey.shade400,
                width: 2,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF009688),
                      ),
                    ),
                  )
                : null,
          ),
          if (label != null) ...[
            const SizedBox(width: 8),
            Text(
              label!,
              style: TextStyle(
                color: isSelected ? const Color(0xFF009688) : Colors.grey.shade800,
              ),
            ),
          ]
        ],
      ),
    );
  }
}
