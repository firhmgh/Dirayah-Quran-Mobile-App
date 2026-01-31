import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Accordion Container Utama
class Accordion extends StatelessWidget {
  final List<AccordionItem> items;
  final bool allowMultipleOpen;

  const Accordion({
    super.key,
    required this.items,
    this.allowMultipleOpen = false,
  });

  @override
  Widget build(BuildContext context) {
    return _AccordionScope(
      allowMultipleOpen: allowMultipleOpen,
      child: Column(
        children: items,
      ),
    );
  }
}

/// Komponen Item Accordion
class AccordionItem extends StatefulWidget {
  final String title;
  final Widget content;
  final bool initiallyExpanded;

  const AccordionItem({
    super.key,
    required this.title,
    required this.content,
    this.initiallyExpanded = false,
  });

  @override
  State<AccordionItem> createState() => _AccordionItemState();
}

class _AccordionItemState extends State<AccordionItem>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    if (_isExpanded) {
      _controller.value = 1.0;
    }
  }

  void _toggleExpanded() {
    final scope = _AccordionScope.of(context);
    if (!scope.allowMultipleOpen) {
      scope.closeAllExcept(this);
    }

    setState(() {
      _isExpanded = !_isExpanded;
      _isExpanded ? _controller.forward() : _controller.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textStyle = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 0.8),
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: _toggleExpanded,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(widget.title, style: textStyle),
                  ),
                  RotationTransition(
                    turns: Tween<double>(
                      begin: 0,
                      end: 0.5,
                    ).animate(_animation),
                    child: const Icon(
                      LucideIcons.chevronDown,
                      size: 20,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizeTransition(
            sizeFactor: _animation,
            axisAlignment: -1,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: widget.content,
            ).animate().fadeIn(duration: 200.ms),
          ),
        ],
      ),
    );
  }

  void collapse() {
    if (_isExpanded) {
      setState(() {
        _isExpanded = false;
        _controller.reverse();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

/// Scope internal untuk mengatur apakah bisa buka beberapa item
class _AccordionScope extends InheritedWidget {
  final bool allowMultipleOpen;
  final List<_AccordionItemState> _registeredItems = [];

  _AccordionScope({
    required this.allowMultipleOpen,
    required super.child,
  });

  static _AccordionScope of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<_AccordionScope>();
    assert(scope != null, 'AccordionItem harus di dalam Accordion');
    return scope!;
  }

  void registerItem(_AccordionItemState state) {
    _registeredItems.add(state);
  }

  void closeAllExcept(_AccordionItemState current) {
    for (final item in _registeredItems) {
      if (item != current) {
        item.collapse();
      }
    }
  }

  @override
  bool updateShouldNotify(covariant _AccordionScope oldWidget) =>
      allowMultipleOpen != oldWidget.allowMultipleOpen;
}
