import 'package:flutter/material.dart';

enum ToggleVariant { defaultVariant, outline }
enum ToggleSize { sm, defaultSize, lg }

class Toggle extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ToggleVariant variant;
  final ToggleSize size;
  final Widget? icon;
  final String? label;
  final bool disabled;

  const Toggle({
    super.key,
    required this.value,
    this.onChanged,
    this.variant = ToggleVariant.defaultVariant,
    this.size = ToggleSize.defaultSize,
    this.icon,
    this.label,
    this.disabled = false,
  });

  @override
  State<Toggle> createState() => _ToggleState();
}

class _ToggleState extends State<Toggle> {
  late bool _isOn;

  @override
  void initState() {
    super.initState();
    _isOn = widget.value;
  }

  void _toggle() {
    if (widget.disabled) return;
    setState(() {
      _isOn = !_isOn;
    });
    if (widget.onChanged != null) {
      widget.onChanged!(_isOn);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Colors.teal; // Sesuaikan dengan AppTheme
    final Color onBackground =
        widget.variant == ToggleVariant.outline ? primaryColor : Colors.white;
    final Color offBackground =
        widget.variant == ToggleVariant.outline ? Colors.transparent : Colors.grey.shade200;
    final double height = widget.size == ToggleSize.sm
        ? 32
        : widget.size == ToggleSize.lg
            ? 40
            : 36;
    final double minWidth = widget.size == ToggleSize.sm
        ? 32
        : widget.size == ToggleSize.lg
            ? 40
            : 36;

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        height: height,
        constraints: BoxConstraints(minWidth: minWidth),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: _isOn ? onBackground : offBackground,
          borderRadius: BorderRadius.circular(8),
          border: widget.variant == ToggleVariant.outline
              ? Border.all(
                  color: _isOn ? primaryColor : Colors.grey.shade400,
                  width: 1.5,
                )
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              widget.icon!,
              const SizedBox(width: 4),
            ],
            if (widget.label != null)
              Text(
                widget.label!,
                style: TextStyle(
                  color: _isOn ? Colors.white : Colors.grey.shade800,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
