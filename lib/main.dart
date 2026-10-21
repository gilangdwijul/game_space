
import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const GameSpaceApp());
}

class GameSpaceApp extends StatelessWidget {
  const GameSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF9B35FF);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GameSpace',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090D18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF090D18),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF151C2D),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}
