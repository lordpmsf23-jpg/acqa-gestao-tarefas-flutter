import 'package:flutter/material.dart';
import 'tema.dart';
import 'tela_login.dart';

void main() {
  runApp(const MeuAppSistemas());
}

class MeuAppSistemas extends StatelessWidget {
  const MeuAppSistemas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ACQA Gestão de Tarefas',
      debugShowCheckedModeBanner:
          false, // Tira aquela faixa vermelha feia de debug
      theme: TemaApp.darkTheme,
      home: const TelaLogin(), // Inicia direto na tela de login
    );
  }
}
