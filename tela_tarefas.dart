import 'package:flutter/material.dart';
import 'controlador_dados.dart';
import 'tema.dart';

class TelaTarefas extends StatefulWidget {
  final DateTime dataSelecionada;
  const TelaTarefas({super.key, required this.dataSelecionada});

  @override
  State<TelaTarefas> createState() => _TelaTarefasState();
}

class _TelaTarefasState extends State<TelaTarefas> {
  // Abre um Dialog (Pop-up) para adicionar a tarefa, conforme sugerido no trabalho
  void _abrirDialogNovaTarefa() {
    final controllerTexto = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: TemaApp.fundoCard,
          title: const Text('Nova Tarefa',
              style: TextStyle(color: TemaApp.textoClaro)),
          content: TextField(
            controller: controllerTexto,
            style: const TextStyle(color: TemaApp.textoClaro),
            decoration: const InputDecoration(hintText: 'Descreva a tarefa...'),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar',
                  style: TextStyle(color: TemaApp.textoSecundario)),
            ),
            ElevatedButton(
              onPressed: () {
                if (controllerTexto.text.isNotEmpty) {
                  controlador.adicionarTarefa(
                      controllerTexto.text, widget.dataSelecionada);
                  Navigator.pop(context);
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final strData =
        "${widget.dataSelecionada.day}/${widget.dataSelecionada.month}/${widget.dataSelecionada.year}";

    return Scaffold(
      appBar: AppBar(title: Text('Tarefas - $strData')),
      // O AnimatedBuilder escuta as mudanças no controlador e recria apenas a lista
      body: AnimatedBuilder(
        animation: controlador,
        builder: (context, child) {
          final tarefasDoDia =
              controlador.obterTarefasDoDia(widget.dataSelecionada);

          if (tarefasDoDia.isEmpty) {
            return const Center(
                child: Text('Nenhuma tarefa programada para hoje.',
                    style: TextStyle(
                        color: TemaApp.textoSecundario, fontSize: 16)));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tarefasDoDia.length,
            itemBuilder: (context, index) {
              final tarefa = tarefasDoDia[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Checkbox(
                    value: tarefa.estaConcluida,
                    onChanged: (valor) =>
                        controlador.alternarStatusTarefa(tarefa.id),
                    activeColor: TemaApp.corSucesso,
                    checkColor: TemaApp.fundoEscuro,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4)),
                  ),
                  title: Text(
                    tarefa.titulo,
                    style: TextStyle(
                      color: tarefa.estaConcluida
                          ? TemaApp.textoSecundario
                          : TemaApp.textoClaro,
                      decoration: tarefa.estaConcluida
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.redAccent),
                    onPressed: () => controlador.removerTarefa(tarefa.id),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirDialogNovaTarefa,
        backgroundColor: TemaApp.corPrimaria,
        child: const Icon(Icons.add, color: TemaApp.fundoEscuro),
      ),
    );
  }
}
