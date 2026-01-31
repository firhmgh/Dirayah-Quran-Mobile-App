import 'package:flutter/material.dart';

/// 🎨 Palet warna utama aplikasi Dirayah Qur'an
class AppColors {
  static const Color primary = Color(0xFF00A86B); // Emerald hijau
  static const Color secondary = Color(0xFF006644); // Hijau tua
  static const Color accent = Color(0xFFF5B400); // Kuning emas
  static const Color background = Color(0xFFF8F9FA); // Abu terang
  static const Color danger = Color(0xFFEF4444); // Merah destruktif
  static const Color muted = Color(0xFFE0E0E0); // Abu lembut
}

/// 🧱 Ukuran radius dan padding global
class AppDimensions {
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;

  static const double paddingSm = 8.0;
  static const double paddingMd = 12.0;
  static const double paddingLg = 16.0;
  static const double paddingXl = 24.0;
}

class StyleUtils {
  /// Gabungkan beberapa `TextStyle` tanpa menimpa properti null.
  static TextStyle mergeTextStyles(List<TextStyle?> styles) {
    TextStyle result = const TextStyle();
    for (final style in styles) {
      if (style != null) result = result.merge(style);
    }
    return result;
  }

  /// Gabungkan beberapa `BoxDecoration` (warna, border, radius).
  static BoxDecoration mergeDecorations(List<BoxDecoration?> decorations) {
    BoxDecoration result = const BoxDecoration();
    for (final d in decorations) {
      if (d == null) continue;
      result = result.copyWith(
        color: d.color ?? result.color,
        borderRadius: d.borderRadius ?? result.borderRadius,
        border: d.border ?? result.border,
        boxShadow: d.boxShadow ?? result.boxShadow,
        gradient: d.gradient ?? result.gradient,
      );
    }
    return result;
  }

  /// Fungsi helper sederhana seperti `cn()` untuk kondisi dinamis.
  /// Contoh: `cn(true, 'highlight')` → `highlight`
  /// Digunakan di Flutter terutama untuk kondisi boolean.
  static T? choose<T>(bool condition, T value) => condition ? value : null;
}

/// 🔠 Font yang digunakan di seluruh aplikasi
class AppFonts {
  static const String arabicFont = 'ScheherazadeNew';
  static const String defaultFont = 'Poppins';
}

/// 🌍 Konstanta global
class AppConstants {
  static const String appName = "Dirayah Qur'an";
  static const String version = "1.0.0";
  static const String copyright =
      "© 2025 Dirayah Qur'an — All Rights Reserved";
}
