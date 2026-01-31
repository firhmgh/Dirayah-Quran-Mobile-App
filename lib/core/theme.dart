import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/color_utils.dart';

class AppTheme {
  // =================== LIGHT THEME ===================
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    primaryColor: AppColors.emeraldPrimary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.emeraldPrimary,
      secondary: AppColors.goldAccent,
      surface: AppColors.cardLight,
      error: AppColors.destructive,
      onPrimary: Colors.white,
      onSecondary: AppColors.textDark,
      onSurface: AppColors.textDark,
      onError: Colors.white,
    ),
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      bodyLarge: const TextStyle(color: AppColors.textDark, fontSize: 16),
      bodyMedium: const TextStyle(color: AppColors.textDark, fontSize: 14),
      headlineSmall: const TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.w600,
        fontSize: 20,
      ),
      titleMedium: const TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cardLight,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.textDark),
      titleTextStyle: TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.mutedLight,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusMd),
        borderSide: const BorderSide(color: AppColors.borderLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusMd),
        borderSide: const BorderSide(color: AppColors.emeraldPrimary),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
      ),
      elevation: 2,
      shadowColor: Colors.black12,
    ),
  );

  // =================== DARK THEME ===================
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    primaryColor: AppColors.emeraldPrimary,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.emeraldPrimary,
      secondary: AppColors.goldAccent,
      surface: AppColors.cardDark,
      error: AppColors.destructive,
      onPrimary: Colors.white,
      onSecondary: AppColors.textDark,
      onSurface: AppColors.textLight,
      onError: Colors.white,
    ),
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      bodyLarge: const TextStyle(color: AppColors.textLight, fontSize: 16),
      bodyMedium: const TextStyle(color: AppColors.textLight, fontSize: 14),
      headlineSmall: const TextStyle(
        color: AppColors.textLight,
        fontWeight: FontWeight.w600,
        fontSize: 20,
      ),
      titleMedium: const TextStyle(
        color: AppColors.textLight,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cardDark,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.textLight),
      titleTextStyle: TextStyle(
        color: AppColors.textLight,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.mutedDark,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusMd),
        borderSide: const BorderSide(color: AppColors.borderDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusMd),
        borderSide: const BorderSide(color: AppColors.emeraldPrimary),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
      ),
      elevation: 2,
      shadowColor: Colors.black26,
    ),
  );

  // =================== ARABIC TEXT STYLE ===================
  static TextStyle arabicTextStyle = const TextStyle(
    fontFamily: 'ScheherazadeNew',
    fontSize: 22,
    fontWeight: FontWeight.w400,
    height: 1.8,
    color: AppColors.textDark,
  );
}
