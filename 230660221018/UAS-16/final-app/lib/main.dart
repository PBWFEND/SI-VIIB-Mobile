import 'package:flutter/material.dart';

import 'halaman-utama.dart';

void main() {
  runApp(const SIPORAApp());
}

class SIPORAApp extends StatelessWidget {
  const SIPORAApp({super.key});

  static const Color warnaUtama = Color(0xFF2459A9);
  static const Color warnaLatar = Color(0xFFF6F8FC);
  static const Color warnaTeks = Color(0xFF263238);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIPORA',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: warnaUtama,
          primary: warnaUtama,
          brightness: Brightness.light,
        ),

        scaffoldBackgroundColor: warnaLatar,
        fontFamily: 'Roboto',

        // Tema AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: warnaLatar,
          foregroundColor: warnaTeks,
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 1,
        ),

        // Tema tombol utama
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: warnaUtama,
            foregroundColor: Colors.white,
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        // Tema tombol outline
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: warnaUtama,
            minimumSize: const Size(48, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        // Tema input form
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFDCE3ED)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFDCE3ED)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: warnaUtama, width: 1.5),
          ),
        ),

        // Tema kartu
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Color(0xFFE8EDF4)),
          ),
        ),

        // Tema teks
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: warnaTeks),
          bodyMedium: TextStyle(color: warnaTeks),
          titleLarge: TextStyle(color: warnaTeks, fontWeight: FontWeight.bold),
        ),
      ),

      home: const HalamanUtama(),
    );
  }
}
