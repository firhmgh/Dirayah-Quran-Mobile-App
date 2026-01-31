import 'package:flutter/material.dart';

/// -----------------------------
/// Tabs Widget — Root Container
/// -----------------------------
class Tabs extends StatefulWidget {
  final List<Widget> tabs;
  final List<Widget> children;
  final TabController? controller;

  const Tabs({
    super.key,
    required this.tabs,
    required this.children,
    this.controller,
  });

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> with SingleTickerProviderStateMixin {
  late TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ??
        TabController(length: widget.tabs.length, vsync: this);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabsList(
          controller: _controller,
          tabs: widget.tabs,
        ),
        const SizedBox(height: 8),
        Expanded(
          child: TabsContent(
            controller: _controller,
            children: widget.children,
          ),
        ),
      ],
    );
  }
}

/// -----------------------------
/// TabsList — Tab Bar
/// -----------------------------
class TabsList extends StatelessWidget {
  final TabController controller;
  final List<Widget> tabs;

  const TabsList({
    super.key,
    required this.controller,
    required this.tabs,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: TabBar(
        controller: controller,
        tabs: tabs,
        indicator: BoxDecoration(
          color: colorScheme.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        labelColor: colorScheme.onPrimary,
        unselectedLabelColor: colorScheme.onSurfaceVariant,
        labelPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}

/// -----------------------------
/// TabsTrigger — Tombol per tab
/// -----------------------------
class TabsTrigger extends StatelessWidget {
  final Widget child;

  const TabsTrigger({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Center(child: child),
    );
  }
}

/// -----------------------------
/// TabsContent — Konten tiap tab
/// -----------------------------
class TabsContent extends StatelessWidget {
  final TabController controller;
  final List<Widget> children;

  const TabsContent({
    super.key,
    required this.controller,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: controller,
      children: children,
    );
  }
}
