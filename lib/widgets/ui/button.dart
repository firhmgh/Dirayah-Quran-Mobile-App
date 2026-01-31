import 'package:flutter/material.dart';

enum ButtonVariant {
  defaultVariant,
  destructive,
  outline,
  secondary,
  ghost,
  link,
}

enum ButtonSize { small, medium, large, icon }

class ButtonWidget extends StatelessWidget {
  final Widget child;
  final ButtonVariant variant;
  final ButtonSize size;
  final VoidCallback? onPressed;
  final bool disabled;
  final double? width;

  const ButtonWidget({
    super.key,
    required this.child,
    this.variant = ButtonVariant.defaultVariant,
    this.size = ButtonSize.medium,
    this.onPressed,
    this.disabled = false,
    this.width,
  });

  // Mapping variant ke style
  Color _backgroundColor(BuildContext context) {
    switch (variant) {
      case ButtonVariant.destructive:
        return Colors.red;
      case ButtonVariant.outline:
        return Colors.transparent;
      case ButtonVariant.secondary:
        return Colors.grey.shade300;
      case ButtonVariant.ghost:
        return Colors.transparent;
      case ButtonVariant.link:
        return Colors.transparent;
      default:
        return Theme.of(context).primaryColor;
    }
  }

  Color _foregroundColor(BuildContext context) {
    switch (variant) {
      case ButtonVariant.destructive:
        return Colors.white;
      case ButtonVariant.outline:
      case ButtonVariant.secondary:
        return Colors.black;
      case ButtonVariant.ghost:
        return Theme.of(context).primaryColor;
      case ButtonVariant.link:
        return Theme.of(context).primaryColor;
      default:
        return Colors.white;
    }
  }

  double _height() {
    switch (size) {
      case ButtonSize.small:
        return 36;
      case ButtonSize.large:
        return 48;
      case ButtonSize.icon:
        return 40;
      default:
        return 42;
    }
  }

  EdgeInsets _padding() {
    switch (size) {
      case ButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 12);
      case ButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 24);
      case ButtonSize.icon:
        return const EdgeInsets.all(8);
      default:
        return const EdgeInsets.symmetric(horizontal: 16);
    }
  }

  BorderSide _border() {
    switch (variant) {
      case ButtonVariant.outline:
        return BorderSide(color: Colors.grey.shade400, width: 1.5);
      default:
        return BorderSide.none;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: _height(),
      child: TextButton(
        onPressed: disabled ? null : onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(_backgroundColor(context)),
          foregroundColor: WidgetStateProperty.all(_foregroundColor(context)),
          padding: WidgetStateProperty.all(_padding()),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: _border(),
            ),
          ),
          overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.hovered)) return Colors.black12;
            if (states.contains(WidgetState.pressed)) return Colors.black26;
            return null;
          }),
        ),
        child: child,
      ),
    );
  }
}
