import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() => runApp(const UtilityApp());

class UtilityApp extends StatelessWidget {
  const UtilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit & CGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: const HomeScreen(),
    );
  }
}

ThemeData _theme(Brightness brightness) {
  return ThemeData(
    colorSchemeSeed: Colors.teal,
    brightness: brightness,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}
