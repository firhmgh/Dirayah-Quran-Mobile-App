import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// 🔹 Breadcrumb Navigation Widget (Flutter Conversion)
/// Original: src/components/ui/breadcrumb.tsx
///
/// ✅ Clean code
/// ✅ Modular
/// ✅ Reusable

class Breadcrumb extends StatelessWidget {
  final List<BreadcrumbItemData> items;
  final TextStyle? textStyle;
  final Color? activeColor;
  final Color? separatorColor;
  final bool showLastAsPage;

  const Breadcrumb({
    super.key,
    required this.items,
    this.textStyle,
    this.activeColor,
    this.separatorColor,
    this.showLastAsPage = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTextStyle = textStyle ??
        Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: Colors.grey[700]);

    return Semantics(
      label: 'breadcrumb',
      child: Wrap(
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 6,
        children: _buildBreadcrumbList(context, effectiveTextStyle),
      ),
    );
  }

  /// 🔹 Build breadcrumb item list
  List<Widget> _buildBreadcrumbList(
      BuildContext context, TextStyle? effectiveTextStyle) {
    final widgets = <Widget>[];

    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final isLast = i == items.length - 1;

      widgets.add(
        BreadcrumbItem(
          label: item.label,
          icon: item.icon,
          onTap: isLast ? null : item.onTap,
          isActive: isLast,
          activeColor: activeColor,
          textStyle: effectiveTextStyle,
          showLastAsPage: showLastAsPage,
        ),
      );

      if (!isLast) {
        widgets.add(
          BreadcrumbSeparator(
            color: separatorColor ?? Colors.grey.shade400,
          ),
        );
      }
    }
    return widgets;
  }
}

/// 🔹 Data Model for each breadcrumb link
class BreadcrumbItemData {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;

  BreadcrumbItemData({
    required this.label,
    this.icon,
    this.onTap,
  });
}

/// 🔹 Single breadcrumb item (with optional icon)
class BreadcrumbItem extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool isActive;
  final Color? activeColor;
  final TextStyle? textStyle;
  final bool showLastAsPage;

  const BreadcrumbItem({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.isActive = false,
    this.activeColor,
    this.textStyle,
    this.showLastAsPage = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? (activeColor ?? Theme.of(context).colorScheme.primary)
        : Colors.grey[700];

    final style = textStyle?.copyWith(
      color: color,
      fontWeight: isActive && showLastAsPage ? FontWeight.bold : null,
    );

    return InkWell(
      onTap: isActive ? null : onTap,
      borderRadius: BorderRadius.circular(4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null)
            Icon(icon, size: 16, color: color),
          if (icon != null) const SizedBox(width: 4),
          Text(label, style: style),
        ],
      ),
    );
  }
}

/// 🔹 Separator (ChevronRight or custom)
class BreadcrumbSeparator extends StatelessWidget {
  final Color? color;

  const BreadcrumbSeparator({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Icon(
      LucideIcons.chevronRight,
      size: 16,
      color: color ?? Colors.grey.shade400,
    );
  }
}

/// 🔹 Ellipsis Component (if breadcrumb too long)
class BreadcrumbEllipsis extends StatelessWidget {
  const BreadcrumbEllipsis({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(LucideIcons.moreHorizontal, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        const Text('...', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
