import 'package:flutter/material.dart';

TextStyle mergeTextStyles(List<TextStyle?> styles) {
  TextStyle result = const TextStyle();
  for (final style in styles) {
    if (style != null) {
      result = result.merge(style);
    }
  }
  return result;
}

/// Helper untuk menggabungkan beberapa [BoxDecoration] secara sederhana
BoxDecoration mergeBoxDecorations(List<BoxDecoration?> decorations) {
  BoxDecoration result = const BoxDecoration();
  for (final deco in decorations) {
    if (deco != null) {
      result = result.copyWith(
        color: deco.color ?? result.color,
        border: deco.border ?? result.border,
        borderRadius: deco.borderRadius ?? result.borderRadius,
        boxShadow: deco.boxShadow ?? result.boxShadow,
        gradient: deco.gradient ?? result.gradient,
        shape: deco.shape,
      );
    }
  }
  return result;
}

/// Helper untuk menggabungkan beberapa kelas/flag boolean
/// mirip clsx untuk conditional className
String mergeClasses(List<String?> classes) {
  return classes.where((c) => c != null && c.isNotEmpty).join(' ');
}
