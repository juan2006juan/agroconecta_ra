import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AgroConectaApp());
}

class AgroConectaApp extends StatelessWidget {
  const AgroConectaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'AgroConecta', debugShowCheckedModeBanner: false,
    theme: temaAgro(), home: const MainScreen());
}
