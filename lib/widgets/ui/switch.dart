import 'package:flutter/material.dart';

/// Custom Switch Widget — Clean & Reusable
/// Mendukung Light/Dark mode & Animasi transisi
class CustomSwitch extends StatefulWidget {
  /// Status awal switch
  final bool value;

  /// Callback saat switch berubah
  final ValueChanged<bool>? onChanged;

  /// Lebar switch (default 48)
  final double width;

  /// Tinggi switch (default 24)
  final double height;

  /// Warna saat aktif
  final Color activeColor;

  /// Warna saat nonaktif
  final Color inactiveColor;

  const CustomSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.width = 48,
    this.height = 24,
    this.activeColor = const Color(0xFF009688),
    this.inactiveColor = const Color(0xFFE0E0E0),
  });

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> with SingleTickerProviderStateMixin {
  late bool _isOn;

  @override
  void initState() {
    super.initState();
    _isOn = widget.value;
  }

  void _toggleSwitch() {
    setState(() => _isOn = !_isOn);
    if (widget.onChanged != null) widget.onChanged!(_isOn);
  }

  @override
  Widget build(BuildContext context) {
    final double thumbSize = widget.height - 4;

    return GestureDetector(
      onTap: _toggleSwitch,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: widget.width,
        height: widget.height,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.height / 2),
          color: _isOn ? widget.activeColor : widget.inactiveColor,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: _isOn ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: thumbSize,
            height: thumbSize,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(0, 1),
                  blurRadius: 2,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
