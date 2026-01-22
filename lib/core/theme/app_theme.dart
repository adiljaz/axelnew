import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeBundle {
  final ThemeData lightTheme;
  final ThemeData darkTheme;

  ThemeBundle({required this.lightTheme, required this.darkTheme});
}

class AppTheme {
  static const List<Color> palette = [
    Color(0xFF2D6CDF),
    Color(0xFF2FBF71),
    Color(0xFF7E57C2),
    Color(0xFFEF6C00),
    Color(0xFFE53935),
  ];

  static ThemeBundle buildTheme({required Color primaryColor, required bool isDarkMode}) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
    );
    final darkScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
    );

    final baseTextTheme = GoogleFonts.poppinsTextTheme();
    final textTheme = baseTextTheme.copyWith(
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: isDarkMode ? darkScheme.onSurface : lightScheme.onSurface,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: isDarkMode ? darkScheme.onSurface : lightScheme.onSurface,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: isDarkMode ? darkScheme.onSurface : lightScheme.onSurface,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: isDarkMode ? darkScheme.onSurface : lightScheme.onSurface,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        color: isDarkMode ? darkScheme.onSurface : lightScheme.onSurface,
      ),
      bodySmall: baseTextTheme.bodySmall?.copyWith(
        color: isDarkMode ? darkScheme.onSurfaceVariant : lightScheme.onSurfaceVariant,
      ),
    );

    const radius = Radius.circular(16);
    const cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(radius),
    );

    final inputDecorationThemeLight = InputDecorationTheme(
      filled: true,
      fillColor: lightScheme.surface,
      border: const OutlineInputBorder(borderRadius: BorderRadius.all(radius)),
      enabledBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(radius),
        borderSide: BorderSide(color: lightScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(radius),
        borderSide: BorderSide(color: lightScheme.primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: TextStyle(color: lightScheme.onSurfaceVariant),
      labelStyle: TextStyle(color: lightScheme.onSurface),
    );

    final inputDecorationThemeDark = InputDecorationTheme(
      filled: true,
      fillColor: darkScheme.surface,
      border: const OutlineInputBorder(borderRadius: BorderRadius.all(radius)),
      enabledBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(radius),
        borderSide: BorderSide(color: darkScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(radius),
        borderSide: BorderSide(color: darkScheme.primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: TextStyle(color: darkScheme.onSurfaceVariant),
      labelStyle: TextStyle(color: darkScheme.onSurface),
    );

    final elevatedButtonThemeLight = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(radius)),
        textStyle: textTheme.labelLarge?.copyWith(color: lightScheme.onPrimary),
      ),
    );

    final elevatedButtonThemeDark = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(radius)),
        textStyle: textTheme.labelLarge?.copyWith(color: darkScheme.onPrimary),
      ),
    );

    final listTileTheme = ListTileThemeData(
      shape: cardShape,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      titleTextStyle: textTheme.titleMedium,
      subtitleTextStyle: textTheme.bodySmall,
      iconColor: isDarkMode ? darkScheme.onSurface : lightScheme.onSurface,
    );

    return ThemeBundle(
      lightTheme: ThemeData(
        colorScheme: lightScheme,
        textTheme: textTheme,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        inputDecorationTheme: inputDecorationThemeLight,
        elevatedButtonTheme: elevatedButtonThemeLight,
        cardTheme: const CardThemeData(
          shape: cardShape,
          elevation: 0,
          margin: EdgeInsets.zero,
        ),
        listTileTheme: listTileTheme,
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(radius)),
          backgroundColor: lightScheme.inverseSurface,
          contentTextStyle: textTheme.bodyMedium?.copyWith(color: lightScheme.onInverseSurface),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: lightScheme.surface,
          foregroundColor: lightScheme.onSurface,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: darkScheme,
        textTheme: textTheme,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF121212),
        inputDecorationTheme: inputDecorationThemeDark,
        elevatedButtonTheme: elevatedButtonThemeDark,
        cardTheme: const CardThemeData(
          shape: cardShape,
          elevation: 0,
          margin: EdgeInsets.zero,
        ),
        listTileTheme: listTileTheme,
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(radius)),
          backgroundColor: darkScheme.inverseSurface,
          contentTextStyle: textTheme.bodyMedium?.copyWith(color: darkScheme.onInverseSurface),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: darkScheme.surface,
          foregroundColor: darkScheme.onSurface,
          elevation: 0,
        ),
      ),
    );
  }
}
