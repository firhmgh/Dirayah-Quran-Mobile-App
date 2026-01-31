import 'package:flutter/material.dart';

/// SheetSide enum untuk menentukan sisi sheet muncul
enum SheetSide { top, right, bottom, left }

/// Main Sheet Widget — seperti <Sheet /> di React
class Sheet extends StatefulWidget {
  final Widget child;
  final SheetSide side;
  final bool isOpen;
  final VoidCallback? onClose;

  const Sheet({
    super.key,
    required this.child,
    this.side = SheetSide.right,
    this.isOpen = false,
    this.onClose,
  });

  @override
  State<Sheet> createState() => _SheetState();
}

class _SheetState extends State<Sheet> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _offsetAnimation = _getOffsetTween().animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    if (widget.isOpen) _controller.forward();
  }

  Tween<Offset> _getOffsetTween() {
    switch (widget.side) {
      case SheetSide.right:
        return Tween(begin: const Offset(1, 0), end: Offset.zero);
      case SheetSide.left:
        return Tween(begin: const Offset(-1, 0), end: Offset.zero);
      case SheetSide.top:
        return Tween(begin: const Offset(0, -1), end: Offset.zero);
      case SheetSide.bottom:
        return Tween(begin: const Offset(0, 1), end: Offset.zero);
    }
  }

  @override
  void didUpdateWidget(covariant Sheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOpen) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.isOpen
        ? Stack(
            children: [
              // Overlay
              GestureDetector(
                onTap: widget.onClose,
                child: AnimatedOpacity(
                  opacity: widget.isOpen ? 1 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    color: Colors.black.withOpacity(0.5),
                  ),
                ),
              ),

              // Sheet Content
              SlideTransition(
                position: _offsetAnimation,
                child: Align(
                  alignment: _getAlignment(),
                  child: Material(
                    elevation: 8,
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: ConstrainedBox(
                      constraints: _getConstraints(context),
                      child: Stack(
                        children: [
                          widget.child,
                          // Close Button
                          Positioned(
                            top: 16,
                            right: 16,
                            child: IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: widget.onClose,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        : const SizedBox.shrink();
  }

  Alignment _getAlignment() {
    switch (widget.side) {
      case SheetSide.right:
        return Alignment.centerRight;
      case SheetSide.left:
        return Alignment.centerLeft;
      case SheetSide.top:
        return Alignment.topCenter;
      case SheetSide.bottom:
        return Alignment.bottomCenter;
    }
  }

  BoxConstraints _getConstraints(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    switch (widget.side) {
      case SheetSide.right:
      case SheetSide.left:
        return BoxConstraints(
          maxWidth: width * 0.75,
          minHeight: height,
          maxHeight: height,
        );
      case SheetSide.top:
      case SheetSide.bottom:
        return BoxConstraints(
          maxHeight: height * 0.5,
          minWidth: width,
          maxWidth: width,
        );
    }
  }
}
