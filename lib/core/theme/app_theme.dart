import "package:flutter/material.dart";

import "font_size.dart";

class AppTheme {
  const AppTheme();

  static ColorScheme lightScheme() => const ColorScheme(
        brightness: Brightness.light,
    primary: Color(0xff005F4E),
    onPrimary: Colors.white,
    primaryContainer: Color(0xff0B6656),

    secondary: Color(0xffE79E85),
    onSecondary: Colors.white,
    secondaryContainer: Color(0xffF4A806),

    tertiary: Color(0xff005E6C),
    tertiaryContainer: Color(0xff25B59B),

    surface: Colors.white,
    onSurface: Color(0xff5A5A5A),
    surfaceTint: Color(0xffBACFCC),


    error: Colors.red,
    onError: Colors.white,

    shadow: Color(0xff000000),
    outline: Color(0xffADB2B7),
    outlineVariant: Color(0xffADB2B7),
      );

  ThemeData light() => theme();

  ThemeData theme() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: lightScheme(),
        textTheme: TextTheme(
          titleSmall: TextStyle(
              fontSize: FontSize.titleSmall, color: lightScheme().onSurface),
          displayLarge: TextStyle(
              fontSize: FontSize.displayLarge,
              fontWeight: FontWeight.bold,
              color: lightScheme().shadow),
          displaySmall: TextStyle(
              fontSize: FontSize.displaySmall,
              color: lightScheme().onTertiaryContainer,
              fontWeight: FontWeight.bold),
          headlineSmall: TextStyle(
              fontSize: FontSize.headlineSmall, color: lightScheme().shadow),
          titleLarge: TextStyle(
              fontSize: FontSize.titleLarge, color: lightScheme().outline),
          bodyMedium: TextStyle(
            fontSize: FontSize.bodyMedium,
            color: lightScheme().shadow,
            fontWeight: FontWeight.bold,
          ),
          labelMedium: TextStyle(
            fontSize: FontSize.labelMedium,
            color: lightScheme().tertiaryContainer,
            fontWeight: FontWeight.bold,
          ),
          labelLarge: TextStyle(
            fontSize: FontSize.labelLarge,
            color: lightScheme().secondary,
          ),
          bodyLarge: TextStyle(
              fontSize: FontSize.bodyLarge, color: lightScheme().secondary),
          labelSmall: TextStyle(
              fontSize: FontSize.labelSmall, color: lightScheme().shadow),
          bodySmall: TextStyle(
              fontSize: FontSize.bodySmall, color: lightScheme().shadow),
          titleMedium: TextStyle(
              fontSize: FontSize.titleMedium,
              color: lightScheme().onSurfaceVariant),
        ),
        appBarTheme: AppBarTheme(
          toolbarHeight: 70,
          titleTextStyle: TextStyle(
              fontSize: FontSize.titleLarge, color: lightScheme().shadow),
          backgroundColor: lightScheme().surface,
          iconTheme: IconThemeData(color: lightScheme().shadow, size: 32),
        ),
        iconTheme: const IconThemeData(size: 16),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: lightScheme().primary,
          selectedItemColor: lightScheme().primaryContainer,
          unselectedItemColor: lightScheme().onErrorContainer,
        ),
        scaffoldBackgroundColor: lightScheme().surface,
        canvasColor: lightScheme().surface,
      );
}
