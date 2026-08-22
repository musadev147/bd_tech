import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomThemeProvider extends ChangeNotifier {
  ThemeData get currentTheme => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F9D58),
          primary: const Color(0xFF0F9D58),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        useMaterial3: true,
      );
}
