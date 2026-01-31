import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppAlertDialog extends StatelessWidget {
  final String title;
  final String description;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;
  final bool isDestructive;

  const AppAlertDialog({
    super.key,
    required this.title,
    required this.description,
    required this.confirmText,
    required this.onConfirm,
    this.cancelText = "Batal",
    this.onCancel,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      backgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Animate(
        effects: const [
          FadeEffect(duration: Duration(milliseconds: 250)),
          ScaleEffect(begin: Offset(0.95, 0.95), end: Offset(1, 1)),
        ],
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// --- Header ---
              Text(
                title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 12),

              /// --- Description ---
              Text(
                description,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),

              /// --- Footer / Action Buttons ---
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Cancel Button
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.secondary,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                      onCancel?.call();
                    },
                    child: Text(cancelText),
                  ),

                  const SizedBox(width: 8),

                  // Confirm Button
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: isDestructive
                          ? theme.colorScheme.error
                          : theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                      onConfirm();
                    },
                    child: Text(confirmText),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ======================================================
/// Helper Function to Show the Dialog
/// ======================================================
Future<void> showAppAlertDialog({
  required BuildContext context,
  required String title,
  required String description,
  required String confirmText,
  required VoidCallback onConfirm,
  String cancelText = "Batal",
  VoidCallback? onCancel,
  bool isDestructive = false,
}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => AppAlertDialog(
      title: title,
      description: description,
      confirmText: confirmText,
      onConfirm: onConfirm,
      cancelText: cancelText,
      onCancel: onCancel,
      isDestructive: isDestructive,
    ),
  );
}
