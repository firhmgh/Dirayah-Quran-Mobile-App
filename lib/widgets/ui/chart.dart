import 'package:flutter/material.dart';

/// Chart configuration for labels, icons, and colors
class ChartConfig {
  final String? label;
  final Color? color;

  const ChartConfig({this.label, this.color});
}

/// ChartContainer widget — wrap FLChart with configurable theme & style
class ChartContainer extends StatelessWidget {
  final Widget chart;
  final Map<String, ChartConfig> config;
  final String? id;
  final double? height;

  const ChartContainer({
    super.key,
    required this.chart,
    required this.config,
    this.id,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.surface.withOpacity(0.05),
      ),
      child: chart,
    );
  }
}

/// Tooltip content for chart
class ChartTooltipContent extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const ChartTooltipContent({
    super.key,
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (color != null)
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            const SizedBox(width: 6),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodySmall),
                Text(value,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ChartLegend widget
class ChartLegendContent extends StatelessWidget {
  final Map<String, ChartConfig> config;

  const ChartLegendContent({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 6,
      children: config.entries.map((e) {
        final cfg = e.value;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (cfg.color != null)
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: cfg.color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            const SizedBox(width: 6),
            Text(cfg.label ?? e.key,
                style: Theme.of(context).textTheme.bodySmall),
          ],
        );
      }).toList(),
    );
  }
}
