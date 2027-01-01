// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const echoAccent = Color(0xFF3DDCFF);
const echoBackground = Color(0xFF0B0D10);
const echoSurface = Color(0xFF15191E);
const echoMuted = Color(0xFF9AA3AD);

ThemeData buildEchoTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(
      primary: echoAccent,
      onPrimary: Color(0xFF041016),
      surface: echoSurface,
      onSurface: Color(0xFFF4F7FA),
      error: Color(0xFFFF6B6B),
    ),
    scaffoldBackgroundColor: echoBackground,
  );

  return base.copyWith(
    textTheme: GoogleFonts.manropeTextTheme(base.textTheme).apply(
      bodyColor: const Color(0xFFF4F7FA),
      displayColor: const Color(0xFFF4F7FA),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: echoBackground,
      foregroundColor: Color(0xFFF4F7FA),
      elevation: 0,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: echoSurface,
      contentTextStyle: TextStyle(color: Color(0xFFF4F7FA)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: echoSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
