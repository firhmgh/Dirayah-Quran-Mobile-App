import 'package:flutter/material.dart';

/// Utility untuk styling umum (mengganti `cn` dari React)
class UiStyles {
  static const borderRadius = BorderRadius.all(Radius.circular(8));
  static const padding = EdgeInsets.all(8);
}

/// Command Palette — Dialog Utama
class CommandDialog extends StatelessWidget {
  final String title;
  final String description;
  final Widget child;
  final bool isOpen;
  final VoidCallback? onClose;

  const CommandDialog({
    super.key,
    this.title = "Command Palette",
    this.description = "Search for a command to run...",
    required this.child,
    this.isOpen = false,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    if (!isOpen) return const SizedBox.shrink();

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      shape: const RoundedRectangleBorder(borderRadius: UiStyles.borderRadius),
      child: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(description,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: Colors.grey)),
                ],
              ),
            ),
            const Divider(height: 1),
            // Content
            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}

/// Input Command
class CommandInput extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const CommandInput({
    super.key,
    required this.controller,
    this.hintText = "Search command...",
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search, size: 20, color: Colors.grey),
          hintText: hintText,
          border: const OutlineInputBorder(
            borderRadius: UiStyles.borderRadius,
          ),
        ),
      ),
    );
  }
}

/// List Command
class CommandList extends StatelessWidget {
  final List<Widget> children;

  const CommandList({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: children,
    );
  }
}

/// Single Command Item
class CommandItem extends StatelessWidget {
  final Widget leading;
  final String label;
  final VoidCallback onTap;
  final String? shortcut;
  final bool isSelected;

  const CommandItem({
    super.key,
    required this.label,
    required this.onTap,
    this.leading = const SizedBox.shrink(),
    this.shortcut,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            leading,
            if (leading != const SizedBox.shrink()) const SizedBox(width: 8),
            Expanded(child: Text(label)),
            if (shortcut != null)
              Text(shortcut!,
                  style: const TextStyle(
                      fontSize: 12, color: Colors.grey, letterSpacing: 1.2)),
          ],
        ),
      ),
    );
  }
}

/// Empty State
class CommandEmpty extends StatelessWidget {
  final String message;

  const CommandEmpty({super.key, this.message = "No commands found"});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text(
          message,
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ),
    );
  }
}

/// Separator
class CommandSeparator extends StatelessWidget {
  const CommandSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1);
  }
}
