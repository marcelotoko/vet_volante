import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../viewmodels/dosagem_view_model.dart';

class DosagemScreen extends StatelessWidget {
  const DosagemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dosagens')),
      body: const _DosagemBody(),
    );
  }
}

class _DosagemBody extends StatefulWidget {
  const _DosagemBody();

  @override
  State<_DosagemBody> createState() => _DosagemBodyState();
}

class _DosagemBodyState extends State<_DosagemBody> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DosagemViewModel>();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SearchBar(
            controller: _searchCtrl,
            hintText: 'Buscar medicamento...',
            leading: const Icon(Icons.search),
            trailing: [
              if (_searchCtrl.text.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchCtrl.clear();
                    vm.search('');
                  },
                ),
            ],
            onChanged: vm.search,
          ),
        ),
        if (vm.isSearching)
          const LinearProgressIndicator()
        else
          const SizedBox(height: 4),
        Expanded(
          child: vm.query.isEmpty
              ? const _EmptyState()
              : vm.resultados.isEmpty
                  ? const _NoResults()
                  : _ResultsList(resultados: vm.resultados),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.medication_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            'Digite o nome do medicamento\npara consultar a dosagem.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 8),
          Text(
            '✅ Funciona offline',
            style: TextStyle(color: Colors.green, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Nenhum medicamento encontrado.',
        style: TextStyle(color: Colors.grey),
      ),
    );
  }
}

class _ResultsList extends StatelessWidget {
  const _ResultsList({required this.resultados});

  final List<MedicamentosTableData> resultados;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: resultados.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) =>
          _MedicamentoCard(med: resultados[index]),
    );
  }
}

class _MedicamentoCard extends StatelessWidget {
  const _MedicamentoCard({required this.med});

  final MedicamentosTableData med;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final especieLabel = switch (med.especie) {
      'cao' => '🐕 Cão',
      'gato' => '🐈 Gato',
      _ => '🐾 Ambos',
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    med.nome,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                Chip(
                  label: Text(especieLabel, style: const TextStyle(fontSize: 12)),
                  backgroundColor: colorScheme.secondaryContainer,
                ),
              ],
            ),
            if (med.nomeGenerico != null) ...[
              const SizedBox(height: 4),
              Text(
                med.nomeGenerico!,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.grey),
              ),
            ],
            const Divider(height: 16),
            _InfoRow(label: '💊 Dosagem', value: med.dosagem),
            _InfoRow(label: '💉 Via', value: med.viaAdministracao),
            if (med.frequencia != null)
              _InfoRow(label: '🔁 Frequência', value: med.frequencia!),
            if (med.contraindicacoes != null)
              _InfoRow(
                label: '⚠️ Contraindicações',
                value: med.contraindicacoes!,
                isWarning: true,
              ),
            if (med.observacoes != null)
              _InfoRow(label: '📝 Obs.', value: med.observacoes!),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.isWarning = false,
  });

  final String label;
  final String value;
  final bool isWarning;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            TextSpan(
              text: value,
              style: isWarning
                  ? const TextStyle(color: Colors.orange)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
