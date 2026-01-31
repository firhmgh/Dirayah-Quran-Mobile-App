import 'package:flutter/material.dart';

/// Utility function untuk merge style / decoration
TextStyle mergeTextStyle(TextStyle base, TextStyle? additional) {
  if (additional == null) return base;
  return base.merge(additional);
}

/// Table Container (Scroll Horizontal)
class TableContainer extends StatelessWidget {
  final Widget child;

  const TableContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: child,
    );
  }
}

/// Table Header
class TableHeader extends StatelessWidget {
  final List<Widget> children;

  const TableHeader({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return TableRowWrapper(
      backgroundColor: Colors.grey.shade200,
      isHeader: true,
      children: children,
    );
  }
}

/// Table Body
class TableBody extends StatelessWidget {
  final List<TableRowWrapper> rows;

  const TableBody({super.key, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: rows,
    );
  }
}

/// Table Footer
class TableFooter extends StatelessWidget {
  final List<Widget> children;

  const TableFooter({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return TableRowWrapper(
      backgroundColor: Colors.grey.shade100,
      isFooter: true,
      children: children,
    );
  }
}

/// Table Row Wrapper
class TableRowWrapper extends StatelessWidget {
  final List<Widget> children;
  final Color? backgroundColor;
  final bool isHeader;
  final bool isFooter;

  const TableRowWrapper({
    super.key,
    required this.children,
    this.backgroundColor,
    this.isHeader = false,
    this.isFooter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? Colors.transparent,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: children
            .map((child) => Expanded(child: child))
            .toList(),
      ),
    );
  }
}

/// Table Cell
class TableCellWidget extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final EdgeInsetsGeometry padding;
  final bool isHeader;

  const TableCellWidget({
    super.key,
    required this.text,
    this.style,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
    this.isHeader = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Text(
        text,
        style: mergeTextStyle(
          TextStyle(
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
          style,
        ),
      ),
    );
  }
}

/// Table Caption
class TableCaption extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const TableCaption({super.key, required this.text, this.style});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Text(
        text,
        style: style ??
            TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
      ),
    );
  }
}
