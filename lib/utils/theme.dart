// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Color primaryColor = Color(0xFF0A2540);
Color secondaryColor = Color(0xFF0066FF);
Color accentColor = Color(0xFF00A3FF);
Color backgroundColor = Color(0xFFF0F7FF);

ThemeData appTheme() {
  return ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
    ),
    textTheme: GoogleFonts.ralewayTextTheme(),
    appBarTheme: AppBarTheme(
      backgroundColor: primaryColor,
      elevation: 0,
      centerTitle: true,
    ),
  );
}
