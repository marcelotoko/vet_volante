import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';

import '../../../core/services/receituario_pdf_service.dart';
import '../../../core/services/vet_perfil_service.dart';
import '../../../data/repositories/cliente_repository.dart';
import '../../../data/repositories/pet_repository.dart';
import '../../../data/repositories/receituario_repository.dart';

class ReceituarioDetalheWidget extends StatelessWidget {
  const ReceituarioDetalheWidget({
    required this.prontuarioId,
    required this.petId,
    super.key,
  });

  final int prontuarioId;
  final int petId;

  @override
  Widget build(BuildContext context) {
    final repo = context.read<IReceituarioRepository>();
    return StreamBuilder<ReceituarioComItens?>(
      stream: repo.watchByProntuario(prontuarioId),
      builder: (context, snapshot) {
        final data = snapshot.data;
        if (data == null) {
          return OutlinedButton.icon(
            onPressed: () =>
                context.push('/receituario/$prontuarioId/$petId'),
            icon: const Icon(Icons.add),
            label: const Text('Criar Receituário'),
          );
        }
        return _ReceituarioCard(
          data: data,
          prontuarioId: prontuarioId,
          petId: petId,
        );
      },
    );
  }
}

class _ReceituarioCard extends StatelessWidget {
  const _ReceituarioCard({
    required this.data,
    required this.prontuarioId,
    required this.petId,
  });

  final ReceituarioComItens data;
  final int prontuarioId;
  final int petId;

  Future<void> _gerarPdf(BuildContext context) async {
    final perfil = context.read<VetPerfilService>().perfil;
    if (!perfil.isConfigured) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Configure seu perfil em Configurações antes de gerar o PDF.',
          ),
        ),
      );
      return;
    }

    final pet = await context.read<IPetRepository>().fetchById(petId);
    if (pet == null || !context.mounted) return;

    final cliente =
        await context.read<IClienteRepository>().fetchById(pet.clienteId);
    if (cliente == null || !context.mounted) return;

    final pdfBytes = await ReceituarioPdfService.generate(
      receituario: data,
      pet: pet,
      cliente: cliente,
      perfil: perfil,
    );

    if (context.mounted) {
      await Printing.sharePdf(
        bytes: pdfBytes,
        filename:
            'receituario_${pet.nome}_${DateTime.now().millisecondsSinceEpoch}.pdf',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '💊 Receituário',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: 'Editar',
                  onPressed: () =>
                      context.push('/receituario/$prontuarioId/$petId'),
                ),
                IconButton(
                  icon: const Icon(Icons.picture_as_pdf_outlined),
                  tooltip: 'Gerar e compartilhar PDF',
                  onPressed: () => _gerarPdf(context),
                ),
              ],
            ),
            if (data.receituario.viaAdministracao != null)
              Text(
                data.receituario.viaAdministracao!,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            const SizedBox(height: 8),
            ...data.itens.map((item) {
              final posologia = [
                item.dose,
                if (item.frequencia != null) item.frequencia!,
                if (item.duracao != null) 'por ${item.duracao}',
              ].join(' · ');
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.medication_outlined,
                      size: 16,
                      color: Colors.teal,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.medicamento,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            posologia,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
            if (data.receituario.observacoes != null) ...[
              const SizedBox(height: 8),
              Text(
                data.receituario.observacoes!,
                style: TextStyle(fontSize: 12, color: Colors.grey[700]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
