import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFF120B24);
  static const card = Color(0xFF1E1438);
  static const card2 = Color(0xFF2A1D4D);
  static const primary = Color(0xFF8B5CF6);
  static const accent = Color(0xFFF472B6);
  static const gold = Color(0xFFFBBF24);
  static const green = Color(0xFF34D399);
  static const textDim = Color(0xFFA79CC4);
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.card,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg,
      elevation: 0,
      centerTitle: true,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.card,
      selectedItemColor: AppColors.accent,
      unselectedItemColor: AppColors.textDim,
      type: BottomNavigationBarType.fixed,
    ),
  );
}

const gradientMain = LinearGradient(
  colors: [AppColors.primary, AppColors.accent],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
);
