import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'controlador_dados.dart';
import 'tela_login.dart';
import 'tema.dart';
import 'tela_tarefas.dart';

class TelaCalendario extends StatefulWidget {
  const TelaCalendario({super.key});

  @override
  State<TelaCalendario> createState() => _TelaCalendarioState();
}

class _TelaCalendarioState extends State<TelaCalendario> {
  DateTime _diaFocado = DateTime.now();
  DateTime? _diaSelecionado;

  void _fazerLogout() {
    controlador.deslogar();
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const TelaLogin()));
  }

  @override
  Widget build(BuildContext context) {
    final nomeUsuario = controlador.usuarioLogado != null
        ? controlador.usuarioLogado![0].toUpperCase() +
            controlador.usuarioLogado!.substring(1)
        : 'Usuário';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Visão Geral'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            tooltip: 'Sair do Sistema',
            onPressed: _fazerLogout,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bem-vindo, $nomeUsuario!',
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: TemaApp.corPrimaria)),
            const SizedBox(height: 24),

            // O AnimatedBuilder faz o calendário "escutar" o controlador em tempo real.
            // Quando uma tarefa é criada ou apagada, o calendário se desenha de novo automaticamente.
            AnimatedBuilder(
                animation: controlador,
                builder: (context, child) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TableCalendar(
                        firstDay: DateTime.utc(2020, 1, 1),
                        lastDay: DateTime.utc(2030, 12, 31),
                        focusedDay: _diaFocado,
                        selectedDayPredicate: (dia) =>
                            isSameDay(_diaSelecionado, dia),

                        // A MÁGICA ACONTECE AQUI: Ele checa cada dia renderizado
                        // Se a lista não for vazia, ele coloca as bolinhas de marcação!
                        eventLoader: (dia) =>
                            controlador.obterTarefasDoDia(dia),

                        onDaySelected: (diaSelecionado, diaFocado) {
                          setState(() {
                            _diaSelecionado = diaSelecionado;
                            _diaFocado = diaFocado;
                          });
                        },
                        headerStyle: const HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                          titleTextStyle: TextStyle(
                              color: TemaApp.textoClaro, fontSize: 18),
                          leftChevronIcon: Icon(Icons.chevron_left,
                              color: TemaApp.corPrimaria),
                          rightChevronIcon: Icon(Icons.chevron_right,
                              color: TemaApp.corPrimaria),
                        ),
                        calendarStyle: const CalendarStyle(
                          defaultTextStyle:
                              TextStyle(color: TemaApp.textoClaro),
                          weekendTextStyle:
                              TextStyle(color: TemaApp.textoSecundario),
                          selectedDecoration: BoxDecoration(
                              color: TemaApp.corPrimaria,
                              shape: BoxShape.circle),
                          selectedTextStyle: TextStyle(
                              color: TemaApp.fundoEscuro,
                              fontWeight: FontWeight.bold),
                          todayDecoration: BoxDecoration(
                              color: TemaApp.fundoCard,
                              shape: BoxShape.circle,
                              border: Border.fromBorderSide(
                                  BorderSide(color: TemaApp.corPrimaria))),
                          todayTextStyle: TextStyle(color: TemaApp.corPrimaria),

                          // ESTILIZAÇÃO DO MARCADOR DE TAREFAS
                          markerDecoration: BoxDecoration(
                              color: TemaApp.corPendente,
                              shape: BoxShape.circle),
                          markersMaxCount:
                              3, // Limita a no máximo 3 bolinhas por dia para não "vazar" do layout
                        ),
                        daysOfWeekStyle: const DaysOfWeekStyle(
                          weekdayStyle:
                              TextStyle(color: TemaApp.textoSecundario),
                          weekendStyle:
                              TextStyle(color: TemaApp.textoSecundario),
                        ),
                      ),
                    ),
                  );
                }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_diaSelecionado != null) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => TelaTarefas(
                                dataSelecionada: _diaSelecionado!)));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Selecione uma data no calendário.')));
                  }
                },
                child: const Text('GERENCIAR TAREFAS DO DIA'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
