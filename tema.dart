import 'package:flutter/material.dart';

class TemaApp {
  // Paleta de Cores Premium (Dark Mode com Ciano)
  static const Color fundoEscuro = Color(0xFF121212);
  static const Color fundoCard = Color(0xFF1E1E2C);
  static const Color corPrimaria = Color(0xFF00E5FF); // Ciano vibrante
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoSecundario = Color(0xFFAAAAAA);
  static const Color corSucesso = Color(0xFF00E676);
  static const Color corPendente = Color(0xFFFFC400);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: fundoEscuro,
      primaryColor: corPrimaria,
      cardColor: fundoCard, // Resolvido o erro de versão aqui!
      appBarTheme: const AppBarTheme(
        backgroundColor: fundoEscuro,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: corPrimaria),
        titleTextStyle: TextStyle(
            color: textoClaro, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: corPrimaria,
          foregroundColor: fundoEscuro,
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fundoCard,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: corPrimaria)),
        labelStyle: const TextStyle(color: textoSecundario),
      ),
    );
  }
}
