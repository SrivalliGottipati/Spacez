import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors tuned to the screenshot
  static const Color brandBrown = Color(0xFF9C582E); // primary ribbon color
  static const Color brandBrownDark = Color(0xFF8B4A23);
  static const Color pageBg = Color(0xFFF6F5F3);
  static const Color lightBeige = Color(0xFFFBF6F3);
  static const Color rewardGreen = Color(0xFF1F7A3A);

  static ThemeData themeData = ThemeData(
    scaffoldBackgroundColor: pageBg,
    primaryColor: brandBrown,
    textTheme: GoogleFonts.interTextTheme(),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      color: Colors.white,
      iconTheme: IconThemeData(color: Colors.black87),
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    ),
  );
}
