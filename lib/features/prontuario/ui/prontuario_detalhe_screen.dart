import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/exame_repository.dart';
import '../../../data/repositories/prontuario_repository.dart';
import '../../receituario/ui/receituario_detalhe_widget.dart';

class ProntuarioDetalheScreen extends StatelessWidget {
  const ProntuarioDetalheScreen({
    required this.prontuarioId,
    required this.petId,
    super.key,
  });

  final int prontuarioId;
  final int petId;

  @override
  Widget build(BuildContext context) {
    final prontuarioRepo = context.read<IProntuarioRepository>();
    final exameRepo = context.read<IExameRepository>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes da Consulta'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Excluir consulta',
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Excluir consulta?'),
                  content: const Text(
                    'Esta ação não pode ser desfeita. Os exames anexados também serão removidos.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: const Text('Cancelar'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: const Text('Excluir'),
                    ),
                  ],
                ),
              );
              if (confirm == true && context.mounted) {
                await prontuarioRepo.delete(prontuarioId);
                if (context.mounted) context.pop();
              }
            },
          ),
        ],
      ),
      body: StreamBuilder<List<ProntuariosTableData>>(
        stream: prontuarioRepo.watchByPet(petId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final prontuario =
              snapshot.data!.where((p) => p.id == prontuarioId).firstOrNull;
          if (prontuario == null) {
            return const Center(child: Text('Consulta não encontrada.'));
          }
          return _ProntuarioDetalheBody(
            prontuario: prontuario,
            exameRepo: exameRepo,
            petId: petId,
          );
        },
      ),
    );
  }
}

class _ProntuarioDetalheBody extends StatelessWidget {
  const _ProntuarioDetalheBody({
    required this.prontuario,
    required this.exameRepo,
    required this.petId,
  });

  final ProntuariosTableData prontuario;
  final IExameRepository exameRepo;
  final int petId;

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd/MM/yyyy', 'pt_BR');

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoCard(
          title: '📅 Consulta',
          children: [
            _InfoRow('Data', fmt.format(prontuario.dataConsulta)),
            if (prontuario.peso != null)
              _InfoRow('Peso', '${prontuario.peso!.toStringAsFixed(1)} kg'),
            _InfoRow('Queixa principal', prontuario.queixaPrincipal),
          ],
        ),
        const SizedBox(height: 12),
        _InfoCard(
          title: '🔍 Anamnese',
          children: [
            if (prontuario.vacinacaoEmDia != null)
              _InfoRow(
                'Vacinação em dia',
                prontuario.vacinacaoEmDia! ? 'Sim' : 'Não',
              ),
            if (prontuario.vermifugacaoEmDia != null)
              _InfoRow(
                'Vermifugação em dia',
                prontuario.vermifugacaoEmDia! ? 'Sim' : 'Não',
              ),
            if (prontuario.alimentacaoNormal != null)
              _InfoRow(
                'Alimentação normal',
                prontuario.alimentacaoNormal! ? 'Sim' : 'Não',
              ),
            if (prontuario.aguaNormal != null)
              _InfoRow(
                'Ingestão de água normal',
                prontuario.aguaNormal! ? 'Sim' : 'Não',
              ),
            if (prontuario.sintomas != null)
              _InfoRow('Sintomas', prontuario.sintomas!),
            if (prontuario.medicamentosEmUso != null)
              _InfoRow('Medicamentos em uso', prontuario.medicamentosEmUso!),
            if (prontuario.doencasAnteriores != null)
              _InfoRow('Doenças anteriores', prontuario.doencasAnteriores!),
            if (prontuario.fezes != null) _InfoRow('Fezes', prontuario.fezes!),
          ],
        ),
        const SizedBox(height: 12),
        _InfoCard(
          title: '🩺 Exame Físico',
          children: [
            if (prontuario.temperatura != null)
              _InfoRow(
                'Temperatura',
                '${prontuario.temperatura!.toStringAsFixed(1)}°C',
              ),
            if (prontuario.mucosas != null)
              _InfoRow('Mucosas', prontuario.mucosas!),
            if (prontuario.achados != null)
              _InfoRow('Achados', prontuario.achados!),
          ],
        ),
        const SizedBox(height: 12),
        _InfoCard(
          title: '🎯 Diagnóstico e Plano',
          children: [
            if (prontuario.hipoteseDiagnostica != null)
              _InfoRow(
                'Hipótese diagnóstica',
                prontuario.hipoteseDiagnostica!,
              ),
            if (prontuario.medicamentosPrescritos != null)
              _InfoRow(
                'Medicamentos prescritos',
                prontuario.medicamentosPrescritos!,
              ),
            if (prontuario.vacinasAplicadas != null)
              _InfoRow('Vacinas aplicadas', prontuario.vacinasAplicadas!),
            if (prontuario.examesSolicitados != null)
              _InfoRow('Exames solicitados', prontuario.examesSolicitados!),
            if (prontuario.retornoEmDias != null)
              _InfoRow('Retorno em', '${prontuario.retornoEmDias} dias'),
            if (prontuario.observacoes != null)
              _InfoRow('Observações', prontuario.observacoes!),
          ],
        ),
        const SizedBox(height: 12),
        ReceituarioDetalheWidget(
          prontuarioId: prontuario.id,
          petId: petId,
        ),
        const SizedBox(height: 12),
        StreamBuilder<List<ExamesTableData>>(
          stream: exameRepo.watchByProntuario(prontuario.id),
          builder: (context, snapshot) {
            final exames = snapshot.data ?? [];
            if (exames.isEmpty) return const SizedBox.shrink();
            return _InfoCard(
              title: '🧪 Resultados de Exames',
              children: exames.map((e) {
                final isAnexado = e.caminhoArquivo != null;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    e.tipoArquivo == 'pdf'
                        ? Icons.picture_as_pdf
                        : Icons.image_outlined,
                    color: e.tipoArquivo == 'pdf'
                        ? Colors.red
                        : Colors.blueGrey,
                  ),
                  title: Text(e.tipo),
                  subtitle: e.dataRealizacao != null
                      ? Text(fmt.format(e.dataRealizacao!))
                      : e.observacoes != null
                          ? Text(e.observacoes!)
                          : null,
                  trailing: isAnexado
                      ? IconButton(
                          icon: const Icon(Icons.open_in_new),
                          tooltip: 'Abrir arquivo',
                          onPressed: () => OpenFilex.open(e.caminhoArquivo!),
                        )
                      : null,
                );
              }).toList(),
            );
          },
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final nonEmpty = children.where((c) => c is! SizedBox).toList();
    if (nonEmpty.isEmpty) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 150,
              child: Text(
                label,
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
            ),
            Expanded(
              child: Text(value, style: const TextStyle(fontSize: 13)),
            ),
          ],
        ),
      );
}
