// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'client.dart';
import 'screens/review_screen.dart';

const _canvas = Color(0xFF0A100F);
const _panel = Color(0xFF111A17);
const _acid = Color(0xFFD3F36B);
const _muted = Color(0xFF8A9890);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevPulse AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _canvas,
        colorScheme: const ColorScheme.dark(
          primary: _acid,
          onPrimary: _canvas,
          surface: _panel,
          onSurface: Color(0xFFEAF0E8),
          error: Color(0xFFFF806F),
        ),
        textTheme: GoogleFonts.manropeTextTheme(
          ThemeData.dark().textTheme,
        ).apply(bodyColor: const Color(0xFFEAF0E8), displayColor: Colors.white),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF0B1210),
          hintStyle: GoogleFonts.manrope(color: _muted),
          labelStyle: GoogleFonts.manrope(color: _muted),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF293630)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF293630)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _acid, width: 1.4),
          ),
        ),
      ),
      home: const ReviewScreen(),
    );
  }
}
