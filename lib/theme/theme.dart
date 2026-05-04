import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'OldLondon',
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(
      surface: Colors.white,
    ),
    textTheme: TextTheme(
      displayLarge: const TextStyle(
        fontFamily: 'Pepperidge Script',
        color: Colors.black,  
      ),
      headlineSmall: GoogleFonts.roboto(
        fontSize: 20,
        color: Colors.black,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.red,
      indicatorColor: Colors.white.withOpacity(0.3),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(color: Colors.white),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'OldLondon',
    scaffoldBackgroundColor: const Color(0xFF2C2C2C), // Dark grey
    colorScheme: const ColorScheme.dark(
      surface: Color(0xFF2C2C2C),
    ),
    textTheme: TextTheme(
      displayLarge: const TextStyle(
        fontFamily: 'Pepperidge Script',
        color: Colors.white,
      ),
      headlineSmall: GoogleFonts.roboto(
        fontSize: 20,
        color: Colors.white,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.red,
      indicatorColor: Colors.white.withOpacity(0.3),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(color: Colors.white),
      ),
    ),
  );
}
