import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Color(0xFF1a1a16),
  colorScheme: ColorScheme.light(
    primary: const Color.fromARGB(26, 255, 255, 255),
    surface: Colors.white30,
    secondary: Colors.white,
    onPrimary: Colors.white70,
  )
  );


final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Color(0xFFFAFAFA),
  colorScheme: ColorScheme.dark(
    primary: const Color.fromARGB(31, 0, 0, 0),
    surface: Colors.black38,
    secondary: Colors.black,
    onPrimary: Colors.black38,
  )
  );



