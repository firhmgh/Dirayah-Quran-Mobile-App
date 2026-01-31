import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// CustomDrawer — drawer fleksibel ala React vaul
class CustomDrawer extends StatelessWidget {
  final Widget child;
  final bool isOpen;
  final VoidCallback onClose;

  const CustomDrawer({
    super.key,
    required this.child,
    required this.isOpen,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🔹 Overlay
        if (isOpen)
          GestureDetector(
            onTap: onClose,
            child: Container(
              color: Colors.black.withOpacity(0.5),
              width: double.infinity,
              height: double.infinity,
            ).animate().fade(duration: 300.ms),
          ),

        // 🔹 Drawer Content
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          top: 0,
          bottom: 0,
          left: isOpen ? 0 : -MediaQuery.of(context).size.width * 0.8,
          child: Material(
            elevation: 16,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.8,
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Column(
                children: [
                  // Header
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: const Text(
                      'Drawer Header',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                  const Divider(height: 1),
                  // Body
                  Expanded(child: child),
                  // Footer
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      onPressed: onClose,
                      child: const Text('Close Drawer'),
                    ),
                  ),
                ],
              ),
            ),
          ).animate().slideX(
                begin: -1,
                end: 0,
                duration: 300.ms,
                curve: Curves.easeOut,
              ),
        ),
      ],
    );
  }
}
