import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final double height;
  final double borderRadius;
  final Color backgroundColor;
  final double elevation;

  const CustomButton({
    super.key,
    required this.child,
    this.onPressed,
    this.height = 56,
    this.borderRadius = 18,
    this.backgroundColor = const Color(0xFFC8A951),
    this.elevation = 6,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius)),
          shadowColor: Colors.black26,
        ),
        child: child,
      ),
    );
  }
}
