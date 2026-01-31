import 'package:flutter/material.dart';

/// Collapsible Root Widget
class Collapsible extends StatefulWidget {
  final Widget Function(BuildContext, bool isOpen) builder;
  final bool initialOpen;
  final Duration animationDuration;

  const Collapsible({
    super.key,
    required this.builder,
    this.initialOpen = false,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  State<Collapsible> createState() => _CollapsibleState();
}

class _CollapsibleState extends State<Collapsible>
    with SingleTickerProviderStateMixin {
  late bool _isOpen;
  late AnimationController _controller;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _isOpen = widget.initialOpen;
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    if (_isOpen) _controller.forward();
  }

  void toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _isOpen);
  }
}

/// Collapsible Trigger Widget
class CollapsibleTrigger extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const CollapsibleTrigger({super.key, required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: child,
    );
  }
}

/// Collapsible Content Widget
class CollapsibleContent extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;

  const CollapsibleContent({super.key, required this.child, required this.animation});

  @override
  Widget build(BuildContext context) {
    return SizeTransition(
      sizeFactor: animation,
      axisAlignment: -1.0,
      child: child,
    );
  }
}
