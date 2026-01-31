import 'package:flutter/material.dart';

/// Custom reusable TextArea widget
/// Clean code, professional, supports placeholder, disabled, styling
class TextArea extends StatelessWidget {
  final String? placeholder;
  final TextEditingController? controller;
  final int minLines;
  final int? maxLines;
  final bool enabled;
  final TextInputType keyboardType;
  final String? errorText;
  final FocusNode? focusNode;

  const TextArea({
    super.key,
    this.placeholder,
    this.controller,
    this.minLines = 4,
    this.maxLines,
    this.enabled = true,
    this.keyboardType = TextInputType.multiline,
    this.errorText,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      minLines: minLines,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: theme.textTheme.bodyMedium,
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: theme.textTheme.bodyMedium?.copyWith(
          color: theme.disabledColor,
        ),
        filled: true,
        fillColor: theme.inputDecorationTheme.fillColor ?? theme.cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: theme.dividerColor,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: theme.primaryColor,
            width: 2,
          ),
        ),
        errorText: errorText,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
    );
  }
}
