import 'package:flutter/material.dart';

/// 🔹 Custom FormField wrapper
class CustomFormField<T> extends StatelessWidget {
  final String? label;
  final String? description;
  final String? initialValue;
  final bool obscureText;
  final FormFieldValidator<T>? validator;
  final FormFieldSetter<T>? onSaved;
  final TextInputType keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const CustomFormField({
    super.key,
    this.label,
    this.description,
    this.initialValue,
    this.obscureText = false,
    this.validator,
    this.onSaved,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      initialValue: initialValue as T?,
      validator: validator,
      onSaved: onSaved,
      builder: (state) {
        final hasError = state.hasError;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (label != null)
              Text(
                label!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: hasError
                          ? Colors.red
                          : Theme.of(context).textTheme.bodyMedium?.color,
                    ),
              ),
            const SizedBox(height: 4),
            TextFormField(
              initialValue: initialValue,
              obscureText: obscureText,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                errorText: hasError ? state.errorText : null,
                prefixIcon: prefixIcon,
                suffixIcon: suffixIcon,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
              ),
              onSaved: (val) => onSaved?.call(val as T?),
            ),
            if (description != null && !hasError)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  description!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
              ),
            if (hasError)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  state.errorText ?? '',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.red,
                      ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// 🔹 Optional reusable Form Wrapper
class CustomForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final Widget child;

  const CustomForm({super.key, required this.formKey, required this.child});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: child,
    );
  }
}
