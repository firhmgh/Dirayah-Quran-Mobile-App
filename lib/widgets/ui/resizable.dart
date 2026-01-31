import 'package:flutter/material.dart';

/// Widget grup panel resizable secara vertikal/horizontal
class ResizablePanelGroup extends StatelessWidget {
  final Axis direction;
  final List<Widget> children;
  final double spacing;

  const ResizablePanelGroup({
    super.key,
    required this.children,
    this.direction = Axis.horizontal,
    this.spacing = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    return direction == Axis.vertical
        ? Column(
            children: _buildChildrenWithHandle(),
          )
        : Row(
            children: _buildChildrenWithHandle(),
          );
  }

  List<Widget> _buildChildrenWithHandle() {
    final List<Widget> widgets = [];
    for (var i = 0; i < children.length; i++) {
      widgets.add(Expanded(child: children[i]));
      if (i < children.length - 1) {
        widgets.add(ResizableHandle(axis: direction));
      }
    }
    return widgets;
  }
}

/// Panel resizable sederhana (hanya wrapper)
class ResizablePanel extends StatelessWidget {
  final Widget child;

  const ResizablePanel({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(child: child);
  }
}

/// Handle untuk resize panel
class ResizableHandle extends StatefulWidget {
  final Axis axis;
  final double thickness;
  final Color color;

  const ResizableHandle({
    super.key,
    this.axis = Axis.horizontal,
    this.thickness = 4.0,
    this.color = Colors.grey,
  });

  @override
  State<ResizableHandle> createState() => _ResizableHandleState();
}

class _ResizableHandleState extends State<ResizableHandle> {
  double? _dragOffset;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onPanUpdate: (details) {
        setState(() {
          _dragOffset = (widget.axis == Axis.horizontal
                  ? details.delta.dx
                  : details.delta.dy) +
              (_dragOffset ?? 0);
        });
      },
      child: MouseRegion(
        cursor: widget.axis == Axis.horizontal
            ? SystemMouseCursors.resizeColumn
            : SystemMouseCursors.resizeRow,
        child: Container(
          width: widget.axis == Axis.horizontal ? widget.thickness : double.infinity,
          height: widget.axis == Axis.vertical ? widget.thickness : double.infinity,
          color: widget.color.withOpacity(0.2),
          child: Center(
            child: Container(
              width: widget.axis == Axis.horizontal ? 2 : 20,
              height: widget.axis == Axis.vertical ? 2 : 20,
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
