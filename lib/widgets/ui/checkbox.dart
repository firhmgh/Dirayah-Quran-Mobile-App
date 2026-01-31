import 'package:flutter/material.dart';

/// CustomCheckbox — checkbox kustom modern ala Radix UI + Lucide React
class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final double size;
  final Color? activeColor;
  final Color? checkColor;
  final Color? borderColor;

  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 24.0,
    this.activeColor,
    this.checkColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color resolvedActiveColor = activeColor ?? theme.colorScheme.primary;
    final Color resolvedCheckColor = checkColor ?? Colors.white;
    final Color resolvedBorderColor = borderColor ?? theme.dividerColor;

    return SizedBox(
      width: size,
      height: size,
      child: GestureDetector(
        onTap: onChanged != null
            ? () => onChanged!(!value)
            : null, // toggle value
        child: Container(
          decoration: BoxDecoration(
            color: value ? resolvedActiveColor : Colors.transparent,
            borderRadius: BorderRadius.circular(4.0),
            border: Border.all(
              color: value ? resolvedActiveColor : resolvedBorderColor,
              width: 2,
            ),
          ),
          child: value
              ? Center(
                  child: Icon(
                    Icons.check,
                    size: size * 0.7,
                    color: resolvedCheckColor,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
