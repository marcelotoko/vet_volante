import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/prontuario_repository.dart';

class ProntuarioFormScreen extends StatefulWidget {
  const ProntuarioFormScreen({required this.petId, super.key});

  final int petId;

  @override
  State<ProntuarioFormScreen> createState() => _ProntuarioFormScreenState();
}

class _ProntuarioFormScreenState extends State<ProntuarioFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Anamnese
  final _queixaCtrl = TextEditingController();
  final _medicamentosUsoCtrl = TextEditingController();
  final _doencasCtrl = TextEditingController();
  final _sintomasCtrl = TextEditingController();
  final _fezesCtrl = TextEditingController();
  bool? _vacinacaoEmDia;
  bool? _vermifugacaoEmDia;
  bool? _alimentacaoNormal;
  bool? _aguaNormal;

  // Exame físico
  final _temperaturaCtrl = TextEditingController();
  final _mucosasCtrl = TextEditingController();
  final _achadosCtrl = TextEditingController();

  // Diagnóstico
  final _hipoteseCtrl = TextEditingController();
  final _medicamentosCtrl = TextEditingController();
  final _examesCtrl = TextEditingController();
  final _retornoCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();

  bool _saving = false;

  @override
  void dispose() {
    _queixaCtrl.dispose();
    _medicamentosUsoCtrl.dispose();
    _doencasCtrl.dispose();
    _sintomasCtrl.dispose();
    _fezesCtrl.dispose();
    _temperaturaCtrl.dispose();
    _mucosasCtrl.dispose();
    _achadosCtrl.dispose();
    _hipoteseCtrl.dispose();
    _medicamentosCtrl.dispose();
    _examesCtrl.dispose();
    _retornoCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final repo = context.read<IProntuarioRepository>();
    await repo.insert(
      ProntuariosTableCompanion(
        petId: Value(widget.petId),
        dataConsulta: Value(DateTime.now()),
        queixaPrincipal: Value(_queixaCtrl.text.trim()),
        vacinacaoEmDia: Value(_vacinacaoEmDia),
        vermifugacaoEmDia: Value(_vermifugacaoEmDia),
        medicamentosEmUso: Value(_medicamentosUsoCtrl.text.trim().isEmpty
            ? null
            : _medicamentosUsoCtrl.text.trim()),
        doencasAnteriores: Value(_doencasCtrl.text.trim().isEmpty
            ? null
            : _doencasCtrl.text.trim()),
        sintomas: Value(
            _sintomasCtrl.text.trim().isEmpty ? null : _sintomasCtrl.text.trim()),
        alimentacaoNormal: Value(_alimentacaoNormal),
        aguaNormal: Value(_aguaNormal),
        fezes: Value(
            _fezesCtrl.text.trim().isEmpty ? null : _fezesCtrl.text.trim()),
        temperatura: Value(
            double.tryParse(_temperaturaCtrl.text.replaceAll(',', '.'))),
        mucosas: Value(
            _mucosasCtrl.text.trim().isEmpty ? null : _mucosasCtrl.text.trim()),
        achados: Value(
            _achadosCtrl.text.trim().isEmpty ? null : _achadosCtrl.text.trim()),
        hipoteseDiagnostica: Value(_hipoteseCtrl.text.trim().isEmpty
            ? null
            : _hipoteseCtrl.text.trim()),
        medicamentosPrescritos: Value(_medicamentosCtrl.text.trim().isEmpty
            ? null
            : _medicamentosCtrl.text.trim()),
        examesSolicitados: Value(_examesCtrl.text.trim().isEmpty
            ? null
            : _examesCtrl.text.trim()),
        retornoEmDias: Value(int.tryParse(_retornoCtrl.text)),
        observacoes: Value(
            _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim()),
      ),
    );

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nova Consulta')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SectionTitle('Queixa Principal'),
            TextFormField(
              controller: _queixaCtrl,
              decoration: const InputDecoration(labelText: 'Motivo da consulta'),
              maxLines: 2,
              validator: (v) => (v?.isEmpty ?? true) ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 16),
            _SectionTitle('Anamnese'),
            _BooleanField(
              label: 'Vacinação em dia?',
              value: _vacinacaoEmDia,
              onChanged: (v) => setState(() => _vacinacaoEmDia = v),
            ),
            _BooleanField(
              label: 'Vermifugação em dia?',
              value: _vermifugacaoEmDia,
              onChanged: (v) => setState(() => _vermifugacaoEmDia = v),
            ),
            _BooleanField(
              label: 'Alimentação normal?',
              value: _alimentacaoNormal,
              onChanged: (v) => setState(() => _alimentacaoNormal = v),
            ),
            _BooleanField(
              label: 'Ingestão de água normal?',
              value: _aguaNormal,
              onChanged: (v) => setState(() => _aguaNormal = v),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _sintomasCtrl,
              decoration: const InputDecoration(labelText: 'Sintomas observados'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _medicamentosUsoCtrl,
              decoration: const InputDecoration(labelText: 'Medicamentos em uso'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _doencasCtrl,
              decoration: const InputDecoration(labelText: 'Doenças anteriores'),
            ),
            const SizedBox(height: 16),
            _SectionTitle('Exame Físico'),
            TextFormField(
              controller: _temperaturaCtrl,
              decoration: const InputDecoration(
                labelText: 'Temperatura (°C)',
                suffixText: '°C',
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _mucosasCtrl,
              decoration: const InputDecoration(labelText: 'Mucosas'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _achadosCtrl,
              decoration: const InputDecoration(labelText: 'Outros achados'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            _SectionTitle('Diagnóstico e Plano'),
            TextFormField(
              controller: _hipoteseCtrl,
              decoration: const InputDecoration(labelText: 'Hipótese diagnóstica'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _medicamentosCtrl,
              decoration: const InputDecoration(labelText: 'Medicamentos prescritos'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _examesCtrl,
              decoration: const InputDecoration(labelText: 'Exames solicitados'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _retornoCtrl,
              decoration: const InputDecoration(
                labelText: 'Retorno em (dias)',
                suffixText: 'dias',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _obsCtrl,
              decoration: const InputDecoration(labelText: 'Observações gerais'),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Salvar Consulta'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _BooleanField extends StatelessWidget {
  const _BooleanField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool? value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          SegmentedButton<bool?>(
            segments: const [
              ButtonSegment(value: true, label: Text('Sim')),
              ButtonSegment(value: false, label: Text('Não')),
            ],
            selected: {value},
            onSelectionChanged: (s) => onChanged(s.first),
            emptySelectionAllowed: true,
          ),
        ],
      ),
    );
  }
}
