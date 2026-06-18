import 'package:flutter/material.dart';
import 'controlador_dados.dart';
import 'tema.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();

  void _fazerCadastro() {
    final sucesso =
        controlador.cadastrar(_emailController.text, _senhaController.text);

    if (sucesso) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Conta criada com sucesso! Faça login.',
                style: TextStyle(color: TemaApp.fundoEscuro)),
            backgroundColor: TemaApp.corSucesso),
      );
      Navigator.pop(context); // Volta para a tela de login
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Erro: E-mail já existe ou campos inválidos.',
                style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo Usuário'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: TemaApp.corPrimaria),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person_add_alt_1,
                  size: 80, color: TemaApp.corPrimaria),
              const SizedBox(height: 32),
              const Text('Crie sua Conta',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: TemaApp.textoClaro)),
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
                  onPressed: _fazerCadastro,
                  child: const Text('CADASTRAR'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
