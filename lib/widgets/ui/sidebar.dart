import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// ----------------------------
/// Sidebar State Controller
/// ----------------------------
class SidebarController extends GetxController {
  var isExpanded = true.obs;
  var isMobileOpen = false.obs;

  void toggle() {
    if (Get.width < 600) {
      isMobileOpen.value = !isMobileOpen.value;
    } else {
      isExpanded.value = !isExpanded.value;
    }
  }

  void openMobile(bool value) => isMobileOpen.value = value;
  void setExpanded(bool value) => isExpanded.value = value;
}

/// ----------------------------
/// Sidebar Widget
/// ----------------------------
class Sidebar extends StatelessWidget {
  final Widget? header;
  final Widget? footer;
  final List<Widget>? menuItems;
  final double width;
  final double collapsedWidth;
  final bool collapsible;

  const Sidebar({
    super.key,
    this.header,
    this.footer,
    this.menuItems,
    this.width = 250,
    this.collapsedWidth = 70,
    this.collapsible = true,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SidebarController());

    return Obx(() {
      final isExpanded = controller.isExpanded.value;
      return LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          final sidebarWidth =
              collapsible ? (isExpanded ? width : collapsedWidth) : width;

          return Stack(
            children: [
              // Mobile Overlay Drawer
              if (isMobile && controller.isMobileOpen.value)
                GestureDetector(
                  onTap: () => controller.openMobile(false),
                  child: Container(
                    color: Colors.black45,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                left: isMobile ? (controller.isMobileOpen.value ? 0 : -width) : 0,
                top: 0,
                bottom: 0,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: sidebarWidth,
                  color: Theme.of(context).colorScheme.surface,
                  child: Column(
                    children: [
                      if (header != null) header!,
                      Expanded(
                        child: menuItems != null
                            ? ListView(
                                padding: EdgeInsets.zero,
                                children: menuItems!,
                              )
                            : const SizedBox.shrink(),
                      ),
                      if (footer != null) footer!,
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      );
    });
  }
}

/// ----------------------------
/// Sidebar Trigger (Toggle)
/// ----------------------------
class SidebarTrigger extends StatelessWidget {
  final double size;

  const SidebarTrigger({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SidebarController>();
    return IconButton(
      icon: Obx(() => Icon(
            controller.isExpanded.value
                ? LucideIcons.chevronLeft
                : LucideIcons.chevronRight,
          )),
      iconSize: size,
      onPressed: controller.toggle,
      tooltip: 'Toggle Sidebar',
    );
  }
}

/// ----------------------------
/// Sidebar Menu Item
/// ----------------------------
class SidebarMenuItem extends StatelessWidget {
  final String title;
  final IconData? icon;
  final bool isActive;
  final VoidCallback? onTap;
  final List<SidebarMenuItem>? subMenu;

  const SidebarMenuItem({
    super.key,
    required this.title,
    this.icon,
    this.isActive = false,
    this.onTap,
    this.subMenu,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SidebarController>();
    final textStyle = TextStyle(
      color: isActive
          ? Theme.of(context).colorScheme.primary
          : Theme.of(context).colorScheme.onSurface,
      fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
    );

    return Obx(() {
      return ExpansionTile(
        leading: icon != null ? Icon(icon, color: textStyle.color) : null,
        title: Text(title, style: textStyle),
        initiallyExpanded: isActive,
        children: subMenu != null ? subMenu! : [],
        onExpansionChanged: (_) => onTap?.call(),
      );
    });
  }
}

/// ----------------------------
/// Sidebar Header & Footer
/// ----------------------------
class SidebarHeader extends StatelessWidget {
  final Widget child;
  const SidebarHeader({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: child,
    );
  }
}

class SidebarFooter extends StatelessWidget {
  final Widget child;
  const SidebarFooter({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: child,
    );
  }
}
