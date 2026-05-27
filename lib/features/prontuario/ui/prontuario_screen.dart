import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../viewmodels/prontuario_view_model.dart';


class ProntuarioScreen extends StatelessWidget {
  const ProntuarioScreen({required this.petId, super.key});

  final int petId;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => ProntuarioViewModel(
        ctx.read(),
        petId,
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Prontuário')),
        body: const _ProntuarioList(),
        floatingActionButton: Builder(
          builder: (ctx) => FloatingActionButton(
            onPressed: () => ctx.push(
              '/pets/$petId/prontuario/novo',
            ),
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}

class _ProntuarioList extends StatelessWidget {
  const _ProntuarioList();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProntuarioViewModel>();
    final items = vm.prontuarios;

    if (items.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.description_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text('Nenhuma consulta registrada.', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final p = items[index];
        final fmt = DateFormat('dd/MM/yyyy', 'pt_BR');
        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.medical_services_outlined)),
            title: Text(p.queixaPrincipal),
            subtitle: Text(fmt.format(p.dataConsulta)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: abrir detalhes do prontuário
            },
          ),
        );
      },
    );
  }
}
