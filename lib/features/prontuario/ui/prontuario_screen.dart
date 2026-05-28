import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_router.dart';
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
        body: _ProntuarioList(petId: petId),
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
  const _ProntuarioList({required this.petId});

  final int petId;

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
            Text('Nenhuma consulta registrada.',
                style: TextStyle(color: Colors.grey)),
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
            leading:
                const CircleAvatar(child: Icon(Icons.medical_services_outlined)),
            title: Text(p.queixaPrincipal),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(fmt.format(p.dataConsulta)),
                if (p.peso != null)
                  Text('Peso: ${p.peso!.toStringAsFixed(1)} kg',
                      style: const TextStyle(fontSize: 12)),
                if (p.hipoteseDiagnostica != null)
                  Text(
                    p.hipoteseDiagnostica!,
                    style: const TextStyle(fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
            isThreeLine: p.peso != null || p.hipoteseDiagnostica != null,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(
              AppRoutes.prontuarioDetalhe
                  .replaceAll(':petId', '$petId')
                  .replaceAll(':prontuarioId', '${p.id}'),
            ),
          ),
        );
      },
    );
  }
}

