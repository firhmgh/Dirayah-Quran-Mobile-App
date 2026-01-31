import 'package:flutter/material.dart';
// optional: warna tema

/// CustomSlider — mendukung single & range slider
class CustomSlider extends StatefulWidget {
  final double? value;
  final RangeValues? rangeValues;
  final double min;
  final double max;
  final ValueChanged<double>? onChanged;
  final ValueChanged<RangeValues>? onRangeChanged;
  final bool isRange;

  const CustomSlider({
    super.key,
    this.value,
    this.rangeValues,
    this.min = 0,
    this.max = 100,
    this.onChanged,
    this.onRangeChanged,
    this.isRange = false,
  });

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  late double _currentValue;
  late RangeValues _currentRange;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value ?? widget.min;
    _currentRange = widget.rangeValues ?? RangeValues(widget.min, widget.max);
  }

  @override
  Widget build(BuildContext context) {
    return widget.isRange
        ? RangeSlider(
            values: _currentRange,
            min: widget.min,
            max: widget.max,
            activeColor: Theme.of(context).primaryColor,
            inactiveColor: Theme.of(context).primaryColor.withOpacity(0.3),
            divisions: (widget.max - widget.min).toInt(),
            labels: RangeLabels(
              _currentRange.start.toStringAsFixed(0),
              _currentRange.end.toStringAsFixed(0),
            ),
            onChanged: (values) {
              setState(() => _currentRange = values);
              if (widget.onRangeChanged != null) {
                widget.onRangeChanged!(values);
              }
            },
          )
        : Slider(
            value: _currentValue.clamp(widget.min, widget.max),
            min: widget.min,
            max: widget.max,
            activeColor: Theme.of(context).primaryColor,
            inactiveColor: Theme.of(context).primaryColor.withOpacity(0.3),
            divisions: (widget.max - widget.min).toInt(),
            label: _currentValue.toStringAsFixed(0),
            onChanged: (value) {
              setState(() => _currentValue = value);
              if (widget.onChanged != null) widget.onChanged!(value);
            },
          );
  }
}
