import 'package:flutter/material.dart';
import 'controlador_dados.dart';
import 'tela_calendario.dart';
import 'tela_cadastro.dart'; // Importamos a nova tela
import 'tema.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();

  void _fazerLogin() {
    if (controlador.autenticar(_emailController.text, _senhaController.text)) {
      // Limpa os campos para quando o usuário fizer logout e voltar pra cá
      _emailController.clear();
      _senhaController.clear();
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const TelaCalendario()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Credenciais inválidas. Tente novamente.',
                style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.developer_mode,
                  size: 80, color: TemaApp.corPrimaria),
              const SizedBox(height: 32),
              const Text('Sistema de Gestão',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: TemaApp.textoClaro)),
              const SizedBox(height: 8),
              const Text('Acesso Restrito',
                  style: TextStyle(color: TemaApp.textoSecundario)),
              const SizedBox(height: 40),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: TemaApp.textoClaro),
                decoration: const InputDecoration(
                    labelText: 'E-mail',
                    prefixIcon: Icon(Icons.email_outlined,
                        color: TemaApp.textoSecundario)),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _senhaController,
                obscureText: true,
                style: const TextStyle(color: TemaApp.textoClaro),
                decoration: const InputDecoration(
                    labelText: 'Senha',
                    prefixIcon: Icon(Icons.lock_outline,
                        color: TemaApp.textoSecundario)),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _fazerLogin,
                  child: const Text('ENTRAR'),
                ),
              ),
              const SizedBox(height: 16),
              // Novo botão para ir para o Cadastro
              TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const TelaCadastro()));
                },
                child: const Text('Ainda não tem conta? Cadastre-se',
                    style: TextStyle(color: TemaApp.corPrimaria)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
