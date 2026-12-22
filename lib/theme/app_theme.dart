import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBlue = Color(0xFF007BB5);
  static const Color accentYellow = Color(0xFFFFD000);
  static const Color accentRed = Color(0xFFE60012);
  static const Color aquaTop = Color(0xFF9CEAF0);
  static const Color aquaMid = Color(0xFFC8F6F8);
  static const Color aquaBottom = Color(0xFF7ADCE6);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [aquaTop, aquaMid, aquaBottom],
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        primary: primaryBlue,
        secondary: accentYellow,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      fontFamily: 'Roboto',
    );
  }
}