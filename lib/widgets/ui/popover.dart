import 'package:flutter/material.dart';

/// Popover Root — mirip Radix Popover
class Popover extends StatefulWidget {
  final Widget child;
  final Widget content;
  final Alignment alignment;
  final double sideOffset;

  const Popover({
    super.key,
    required this.child,
    required this.content,
    this.alignment = Alignment.center,
    this.sideOffset = 4.0,
  });

  @override
  State<Popover> createState() => _PopoverState();
}

class _PopoverState extends State<Popover> with SingleTickerProviderStateMixin {
  late final OverlayEntry _overlayEntry;
  late final AnimationController _controller;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  void _togglePopover() {
    if (_isOpen) {
      _controller.reverse();
      _overlayEntry.remove();
    } else {
      _overlayEntry = _createOverlay();
      Overlay.of(context).insert(_overlayEntry);
      _controller.forward();
    }
    _isOpen = !_isOpen;
  }

  OverlayEntry _createOverlay() {
    RenderBox box = context.findRenderObject() as RenderBox;
    Offset position = box.localToGlobal(Offset.zero);
    Size size = box.size;

    return OverlayEntry(
      builder: (context) {
        return Positioned(
          left: position.dx,
          top: position.dy + size.height + widget.sideOffset,
          child: Material(
            color: Colors.transparent,
            child: FadeTransition(
              opacity: _controller.drive(Tween(begin: 0.0, end: 1.0)),
              child: ScaleTransition(
                scale: _controller.drive(Tween(begin: 0.95, end: 1.0)),
                child: Container(
                  width: 280,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      )
                    ],
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                  child: widget.content,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _togglePopover,
      behavior: HitTestBehavior.translucent,
      child: widget.child,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
