import 'package:flutter/material.dart';

// Modelo de Dados da Tarefa
class Tarefa {
  final String id;
  final String titulo;
  final DateTime data;
  bool estaConcluida;

  Tarefa({required this.titulo, required this.data, this.estaConcluida = false})
      : id = DateTime.now().millisecondsSinceEpoch.toString();
}

// Controlador Global
class ControladorDados extends ChangeNotifier {
  // Simulação de Banco de Dados de Usuários e Tarefas
  final Map<String, String> _usuarios = {
    'admin@admin.com': '123456'
  }; // Usuário padrão para testes
  final List<Tarefa> _tarefas = [];

  bool isLogado = false;
  String? usuarioLogado; // Para podermos exibir o nome na tela

  // Lógica de Autenticação
  bool autenticar(String email, String senha) {
    if (_usuarios.containsKey(email) && _usuarios[email] == senha) {
      isLogado = true;
      usuarioLogado =
          email.split('@')[0]; // Pega a primeira parte do email como "nome"
      return true;
    }
    return false;
  }

  // Lógica de Cadastro
  bool cadastrar(String email, String senha) {
    if (_usuarios.containsKey(email) || email.isEmpty || senha.isEmpty) {
      return false; // Usuário já existe ou dados em branco
    }
    _usuarios[email] = senha;
    return true;
  }

  // Lógica de Logout
  void deslogar() {
    isLogado = false;
    usuarioLogado = null;
  }

  // Operações de CRUD de Tarefas
  void adicionarTarefa(String titulo, DateTime data) {
    _tarefas.add(Tarefa(titulo: titulo, data: data));
    notifyListeners();
  }

  void alternarStatusTarefa(String id) {
    final index = _tarefas.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tarefas[index].estaConcluida = !_tarefas[index].estaConcluida;
      notifyListeners();
    }
  }

  void removerTarefa(String id) {
    _tarefas.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  // Lógica de Ordenação
  List<Tarefa> obterTarefasDoDia(DateTime dataDesejada) {
    var tarefasDoDia = _tarefas.where((t) {
      return t.data.year == dataDesejada.year &&
          t.data.month == dataDesejada.month &&
          t.data.day == dataDesejada.day;
    }).toList();

    tarefasDoDia.sort((a, b) {
      if (a.estaConcluida != b.estaConcluida) {
        return a.estaConcluida ? 1 : -1;
      }
      return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
    });

    return tarefasDoDia;
  }
}

final controlador = ControladorDados();
