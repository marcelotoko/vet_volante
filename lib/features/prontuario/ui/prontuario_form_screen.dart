import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/exame_repository.dart';
import '../../../data/repositories/prontuario_repository.dart';

class _ExameLocal {
  _ExameLocal({
    required this.tipo,
    this.dataRealizacao,
    this.caminhoArquivo,
    this.tipoArquivo,
    this.observacoes,
  });
  final String tipo;
  final DateTime? dataRealizacao;
  final String? caminhoArquivo;
  final String? tipoArquivo;
  final String? observacoes;
}

class ProntuarioFormScreen extends StatefulWidget {
  const ProntuarioFormScreen({required this.petId, super.key});
  final int petId;

  @override
  State<ProntuarioFormScreen> createState() => _ProntuarioFormScreenState();
}

class _ProntuarioFormScreenState extends State<ProntuarioFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Queixa + Peso
  final _queixaCtrl = TextEditingController();
  final _pesoCtrl = TextEditingController();

  // Anamnese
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
  final _examesSolicitadosCtrl = TextEditingController();
  final _vacinasAplicadasCtrl = TextEditingController();
  final _retornoCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();

  // Exames anexados
  final List<_ExameLocal> _exames = [];

  bool _saving = false;

  @override
  void dispose() {
    _queixaCtrl.dispose();
    _pesoCtrl.dispose();
    _medicamentosUsoCtrl.dispose();
    _doencasCtrl.dispose();
    _sintomasCtrl.dispose();
    _fezesCtrl.dispose();
    _temperaturaCtrl.dispose();
    _mucosasCtrl.dispose();
    _achadosCtrl.dispose();
    _hipoteseCtrl.dispose();
    _medicamentosCtrl.dispose();
    _examesSolicitadosCtrl.dispose();
    _vacinasAplicadasCtrl.dispose();
    _retornoCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final prontuarioRepo = context.read<IProntuarioRepository>();
    final exameRepo = context.read<IExameRepository>();

    final prontuarioId = await prontuarioRepo.insert(
      ProntuariosTableCompanion(
        petId: Value(widget.petId),
        dataConsulta: Value(DateTime.now()),
        queixaPrincipal: Value(_queixaCtrl.text.trim()),
        peso: Value(double.tryParse(_pesoCtrl.text.replaceAll(',', '.'))),
        vacinacaoEmDia: Value(_vacinacaoEmDia),
        vermifugacaoEmDia: Value(_vermifugacaoEmDia),
        medicamentosEmUso: Value(_medicamentosUsoCtrl.text.trim().isEmpty
            ? null
            : _medicamentosUsoCtrl.text.trim()),
        doencasAnteriores: Value(
            _doencasCtrl.text.trim().isEmpty ? null : _doencasCtrl.text.trim()),
        sintomas: Value(_sintomasCtrl.text.trim().isEmpty
            ? null
            : _sintomasCtrl.text.trim()),
        alimentacaoNormal: Value(_alimentacaoNormal),
        aguaNormal: Value(_aguaNormal),
        fezes: Value(
            _fezesCtrl.text.trim().isEmpty ? null : _fezesCtrl.text.trim()),
        temperatura: Value(
            double.tryParse(_temperaturaCtrl.text.replaceAll(',', '.'))),
        mucosas: Value(_mucosasCtrl.text.trim().isEmpty
            ? null
            : _mucosasCtrl.text.trim()),
        achados: Value(_achadosCtrl.text.trim().isEmpty
            ? null
            : _achadosCtrl.text.trim()),
        hipoteseDiagnostica: Value(_hipoteseCtrl.text.trim().isEmpty
            ? null
            : _hipoteseCtrl.text.trim()),
        medicamentosPrescritos: Value(_medicamentosCtrl.text.trim().isEmpty
            ? null
            : _medicamentosCtrl.text.trim()),
        examesSolicitados: Value(_examesSolicitadosCtrl.text.trim().isEmpty
            ? null
            : _examesSolicitadosCtrl.text.trim()),
        vacinasAplicadas: Value(_vacinasAplicadasCtrl.text.trim().isEmpty
            ? null
            : _vacinasAplicadasCtrl.text.trim()),
        retornoEmDias: Value(int.tryParse(_retornoCtrl.text)),
        observacoes: Value(
            _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim()),
      ),
    );

    for (final e in _exames) {
      await exameRepo.insert(
        ExamesTableCompanion(
          prontuarioId: Value(prontuarioId),
          tipo: Value(e.tipo),
          dataRealizacao: Value(e.dataRealizacao),
          caminhoArquivo: Value(e.caminhoArquivo),
          tipoArquivo: Value(e.tipoArquivo),
          observacoes: Value(e.observacoes),
        ),
      );
    }

    if (mounted) context.pop();
  }

  void _openAddExameSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AddExameSheet(
        onAdd: (exame) {
          setState(() => _exames.add(exame));
        },
      ),
    );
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
            const SizedBox(height: 12),
            TextFormField(
              controller: _pesoCtrl,
              decoration: const InputDecoration(
                labelText: 'Peso atual',
                suffixText: 'kg',
              ),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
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
              decoration:
                  const InputDecoration(labelText: 'Sintomas observados'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _medicamentosUsoCtrl,
              decoration:
                  const InputDecoration(labelText: 'Medicamentos em uso'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _doencasCtrl,
              decoration:
                  const InputDecoration(labelText: 'Doenças anteriores'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _fezesCtrl,
              decoration:
                  const InputDecoration(labelText: 'Fezes (consistência/cor)'),
            ),
            const SizedBox(height: 16),
            _SectionTitle('Exame Físico'),
            TextFormField(
              controller: _temperaturaCtrl,
              decoration: const InputDecoration(
                labelText: 'Temperatura (°C)',
                suffixText: '°C',
              ),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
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
              decoration: const InputDecoration(
                  labelText: 'Hipótese diagnóstica / Prognóstico'),
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _medicamentosCtrl,
              decoration:
                  const InputDecoration(labelText: 'Medicamentos prescritos'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _vacinasAplicadasCtrl,
              decoration: const InputDecoration(
                  labelText: 'Vacinas aplicadas nesta consulta'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _examesSolicitadosCtrl,
              decoration:
                  const InputDecoration(labelText: 'Exames solicitados'),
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
              decoration:
                  const InputDecoration(labelText: 'Observações gerais'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            _SectionTitle('Resultados de Exames'),
            if (_exames.isNotEmpty) ...[
              ..._exames.asMap().entries.map((entry) {
                final i = entry.key;
                final e = entry.value;
                final fmt = DateFormat('dd/MM/yyyy', 'pt_BR');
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
                      : null,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => setState(() => _exames.removeAt(i)),
                  ),
                );
              }),
              const Divider(),
            ],
            OutlinedButton.icon(
              onPressed: _openAddExameSheet,
              icon: const Icon(Icons.attach_file),
              label: const Text('Adicionar Resultado de Exame'),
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

class _AddExameSheet extends StatefulWidget {
  const _AddExameSheet({required this.onAdd});
  final ValueChanged<_ExameLocal> onAdd;

  @override
  State<_AddExameSheet> createState() => _AddExameSheetState();
}

class _AddExameSheetState extends State<_AddExameSheet> {
  final _tipoCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();
  DateTime? _dataRealizacao;
  String? _caminhoArquivo;
  String? _tipoArquivo;
  String? _nomeArquivo;

  @override
  void dispose() {
    _tipoCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;
      final ext = file.extension?.toLowerCase() ?? '';
      setState(() {
        _caminhoArquivo = file.path;
        _nomeArquivo = file.name;
        _tipoArquivo = ext == 'pdf' ? 'pdf' : 'foto';
      });
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      locale: const Locale('pt', 'BR'),
    );
    if (picked != null) setState(() => _dataRealizacao = picked);
  }

  void _add() {
    final tipo = _tipoCtrl.text.trim();
    if (tipo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe o tipo de exame.')),
      );
      return;
    }
    widget.onAdd(
      _ExameLocal(
        tipo: tipo,
        dataRealizacao: _dataRealizacao,
        caminhoArquivo: _caminhoArquivo,
        tipoArquivo: _tipoArquivo,
        observacoes: _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim(),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd/MM/yyyy', 'pt_BR');
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Adicionar Resultado de Exame',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _tipoCtrl,
            decoration: const InputDecoration(
              labelText: 'Tipo de exame *',
              hintText: 'ex: Hemograma, Urina, Ultrassom',
            ),
            autofocus: true,
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_today, size: 18),
            label: Text(
              _dataRealizacao != null
                  ? 'Realizado em: ${fmt.format(_dataRealizacao!)}'
                  : 'Data de realização',
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _pickFile,
            icon: Icon(
              _tipoArquivo == 'pdf'
                  ? Icons.picture_as_pdf
                  : Icons.attach_file,
              size: 18,
            ),
            label: Text(_nomeArquivo ?? 'Anexar PDF ou Foto'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _obsCtrl,
            decoration: const InputDecoration(labelText: 'Observações'),
            maxLines: 2,
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _add,
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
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
  Widget build(BuildContext context) => Padding(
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

