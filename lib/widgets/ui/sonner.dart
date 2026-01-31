import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

/// 🔹 Sonner — Toast / Notifikasi Pop-up Tema-aware
/// Memudahkan menampilkan toast dengan style konsisten
class Sonner {
  /// Menampilkan toast singkat (default 2 detik)
  static void show(
    String message, {
    ToastGravity gravity = ToastGravity.BOTTOM,
    int duration = 2, // detik
    Color? backgroundColor,
    Color? textColor,
    double? fontSize,
  }) {
    Fluttertoast.showToast(
      msg: message,
      gravity: gravity,
      toastLength: duration == 2 ? Toast.LENGTH_SHORT : Toast.LENGTH_LONG,
      backgroundColor: backgroundColor ?? _defaultBackgroundColor(),
      textColor: textColor ?? _defaultTextColor(),
      fontSize: fontSize ?? 14.0,
    );
  }

  /// 🔹 Default background sesuai tema (light/dark)
  static Color _defaultBackgroundColor() {
    final brightness = WidgetsBinding.instance.window.platformBrightness;
    return brightness == Brightness.dark
        ? Colors.grey[850]!
        : Colors.white;
  }

  /// 🔹 Default text color sesuai tema
  static Color _defaultTextColor() {
    final brightness = WidgetsBinding.instance.window.platformBrightness;
    return brightness == Brightness.dark
        ? Colors.white
        : Colors.black87;
  }
}
