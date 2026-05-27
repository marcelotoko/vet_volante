import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_router.dart';
import '../../../data/models/agendamento_com_cliente.dart';
import '../viewmodels/agenda_view_model.dart';

class AgendaScreen extends StatelessWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            tooltip: 'Hoje',
            onPressed: () =>
                context.read<AgendaViewModel>().selectDate(DateTime.now()),
          ),
        ],
      ),
      body: const _AgendaBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.agendamentoNovo),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _AgendaBody extends StatelessWidget {
  const _AgendaBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AgendaViewModel>();

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        const threshold = 100.0;
        final velocity = details.primaryVelocity ?? 0;
        if (velocity > threshold) {
          vm.previousDay();
        } else if (velocity < -threshold) {
          vm.nextDay();
        }
      },
      child: Column(
        children: [
          _DateSelector(
            selectedDate: vm.selectedDate,
            onDateSelected: vm.selectDate,
            onPrevious: vm.previousDay,
            onNext: vm.nextDay,
          ),
          const Divider(height: 1),
          Expanded(child: _AgendamentosList(vm: vm)),
        ],
      ),
    );
  }
}

class _DateSelector extends StatelessWidget {
  const _DateSelector({
    required this.selectedDate,
    required this.onDateSelected,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat("EEE, dd 'de' MMM", 'pt_BR');
    final isToday = _isSameDay(selectedDate, DateTime.now());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            tooltip: 'Dia anterior',
            onPressed: onPrevious,
          ),
          Expanded(
            child: InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  locale: const Locale('pt', 'BR'),
                );
                if (picked != null) onDateSelected(picked);
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.calendar_today, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      fmt.format(selectedDate),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (isToday) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color:
                              Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Hoje',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context)
                                .colorScheme
                                .onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            tooltip: 'Próximo dia',
            onPressed: onNext,
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _AgendamentosList extends StatelessWidget {
  const _AgendamentosList({required this.vm});

  final AgendaViewModel vm;

  @override
  Widget build(BuildContext context) {
    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (vm.agendamentos.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_available, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Nenhum atendimento neste dia.',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 4),
            Text(
              'Arraste para navegar entre os dias',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: vm.agendamentos.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) =>
          _AgendamentoCard(item: vm.agendamentos[index]),
    );
  }
}

class _AgendamentoCard extends StatelessWidget {
  const _AgendamentoCard({required this.item});

  final AgendamentoComCliente item;

  @override
  Widget build(BuildContext context) {
    final hora = DateFormat('HH:mm').format(item.agendamento.dataHora);
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorScheme.primaryContainer,
          child: Text(
            hora,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        title: Text(
          '${item.cliente.nome} (${item.agendamento.bairro})',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(item.agendamento.motivoConsulta ?? 'Consulta'),
        trailing: _StatusChip(status: item.agendamento.status),
        onTap: () {
          // TODO: abrir detalhes do agendamento
        },
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      'concluido' => ('Concluído', Colors.green),
      'cancelado' => ('Cancelado', Colors.red),
      _ => ('Agendado', Colors.blue),
    };
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 11)),
      backgroundColor: color.withAlpha(30),
      side: BorderSide(color: color.withAlpha(80)),
      padding: EdgeInsets.zero,
    );
  }
}
