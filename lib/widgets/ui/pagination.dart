import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

typedef OnPageChange = void Function(int page);

class Pagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final OnPageChange? onPageChange;

  const Pagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onPageChange,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [];

    // Previous button
    pages.add(_PaginationButton(
      icon: LucideIcons.chevronLeft,
      label: "Previous",
      isEnabled: currentPage > 1,
      onPressed: () => onPageChange?.call(currentPage - 1),
    ));

    // Page buttons with ellipsis if needed
    for (int i = 1; i <= totalPages; i++) {
      if (i == 1 || i == totalPages || (i >= currentPage - 1 && i <= currentPage + 1)) {
        pages.add(_PageButton(
          page: i,
          isActive: i == currentPage,
          onPressed: () => onPageChange?.call(i),
        ));
      } else if (i == 2 && currentPage > 3) {
        pages.add(const _Ellipsis());
      } else if (i == totalPages - 1 && currentPage < totalPages - 2) {
        pages.add(const _Ellipsis());
      }
    }

    // Next button
    pages.add(_PaginationButton(
      icon: LucideIcons.chevronRight,
      label: "Next",
      isEnabled: currentPage < totalPages,
      onPressed: () => onPageChange?.call(currentPage + 1),
    ));

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: pages,
    );
  }
}

class _PageButton extends StatelessWidget {
  final int page;
  final bool isActive;
  final VoidCallback? onPressed;

  const _PageButton({
    required this.page,
    this.isActive = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? Theme.of(context).primaryColor : Colors.grey[200],
          foregroundColor: isActive ? Colors.white : Colors.black,
          minimumSize: const Size(40, 40),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Text(
          page.toString(),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _PaginationButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isEnabled;
  final VoidCallback? onPressed;

  const _PaginationButton({
    required this.icon,
    required this.label,
    this.isEnabled = true,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
      onPressed: isEnabled ? onPressed : null,
      color: isEnabled ? Theme.of(context).primaryColor : Colors.grey,
    );
  }
}

class _Ellipsis extends StatelessWidget {
  const _Ellipsis();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.0),
      child: Icon(LucideIcons.moreHorizontal, size: 18, color: Colors.grey),
    );
  }
}
