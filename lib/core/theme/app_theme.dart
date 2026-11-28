import 'package:flutter/material.dart';

ThemeData temaAgro() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff286347)),
  scaffoldBackgroundColor: const Color(0xfff6f8f4),
  inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder(), filled: true, fillColor: Colors.white),
  cardTheme: const CardThemeData(color: Colors.white, elevation: 0, margin: EdgeInsets.zero),
);
