import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/medicamento_repository.dart';
import '../../../data/repositories/pet_repository.dart';
import '../../../data/repositories/receituario_repository.dart';

class _ItemLocal {
  _ItemLocal({
    required this.medicamento,
    required this.dose,
    this.frequencia,
    this.duracao,
    this.observacoes,
  });

  String medicamento;
  String dose;
  String? frequencia;
  String? duracao;
  String? observacoes;
}

class ReceituarioFormScreen extends StatefulWidget {
  const ReceituarioFormScreen({
    required this.prontuarioId,
    required this.petId,
    this.existing,
    super.key,
  });

  final int prontuarioId;
  final int petId;
  final ReceituarioComItens? existing;

  @override
  State<ReceituarioFormScreen> createState() => _ReceituarioFormScreenState();
}

class _ReceituarioFormScreenState extends State<ReceituarioFormScreen> {
  static const _vias = [
    'Uso Oral',
    'Uso Tópico',
    'Uso Parenteral',
    'Uso Oftálmico',
    'Uso Otológico',
  ];

  String? _viaSelected;
  final _viaOutraCtrl = TextEditingController();
  bool _viaOutra = false;
  final _obsCtrl = TextEditingController();
  final List<_ItemLocal> _itens = [];
  bool _saving = false;
  double? _petPeso;

  @override
  void initState() {
    super.initState();
    _loadPet();
    if (widget.existing != null) {
      final rec = widget.existing!.receituario;
      final via = rec.viaAdministracao;
      if (via != null && _vias.contains(via)) {
        _viaSelected = via;
      } else if (via != null) {
        _viaOutra = true;
        _viaOutraCtrl.text = via;
      }
      _obsCtrl.text = rec.observacoes ?? '';
      _itens.addAll(
        widget.existing!.itens.map(
          (i) => _ItemLocal(
            medicamento: i.medicamento,
            dose: i.dose,
            frequencia: i.frequencia,
            duracao: i.duracao,
            observacoes: i.observacoes,
          ),
        ),
      );
    }
  }

  Future<void> _loadPet() async {
    final pet = await context.read<IPetRepository>().fetchById(widget.petId);
    if (mounted && pet != null) {
      setState(() => _petPeso = pet.peso);
    }
  }

  @override
  void dispose() {
    _viaOutraCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  String get _viaFinal {
    if (_viaOutra) return _viaOutraCtrl.text.trim();
    return _viaSelected ?? '';
  }

  Future<void> _save() async {
    if (_itens.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Adicione pelo menos um medicamento.')),
      );
      return;
    }
    setState(() => _saving = true);
    final repo = context.read<IReceituarioRepository>();
    await repo.upsertReceituario(
      ReceituarioTableCompanion(
        prontuarioId: Value(widget.prontuarioId),
        viaAdministracao: Value(_viaFinal.isEmpty ? null : _viaFinal),
        observacoes: Value(
          _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim(),
        ),
      ),
      _itens
          .map(
            (i) => ReceituarioItemTableCompanion(
              medicamento: Value(i.medicamento),
              dose: Value(i.dose),
              frequencia: Value(i.frequencia),
              duracao: Value(i.duracao),
              observacoes: Value(i.observacoes),
            ),
          )
          .toList(),
    );
    if (mounted) context.pop();
  }

  Future<void> _saveAsTemplate() async {
    if (_itens.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Adicione pelo menos um medicamento.')),
      );
      return;
    }
    final nome = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final ctrl = TextEditingController();
        return AlertDialog(
          title: const Text('Nome do template'),
          content: TextField(
            controller: ctrl,
            decoration: const InputDecoration(
              hintText: 'ex: Protocolo pós-cirúrgico',
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
    if (nome == null || nome.isEmpty || !mounted) return;

    final repo = context.read<IReceituarioRepository>();
    final fakeRec = ReceituarioComItens(
      receituario: ReceituarioTableData(
        id: 0,
        prontuarioId: widget.prontuarioId,
        viaAdministracao: _viaFinal.isEmpty ? null : _viaFinal,
        observacoes:
            _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim(),
        criadoEm: DateTime.now(),
      ),
      itens: _itens
          .map(
            (i) => ReceituarioItemTableData(
              id: 0,
              receituarioId: 0,
              medicamento: i.medicamento,
              dose: i.dose,
              frequencia: i.frequencia,
              duracao: i.duracao,
              observacoes: i.observacoes,
            ),
          )
          .toList(),
    );
    await repo.saveTemplate(nome, fakeRec);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Template "$nome" salvo!')),
      );
    }
  }

  Future<void> _loadTemplate() async {
    final repo = context.read<IReceituarioRepository>();
    final templates = await repo.watchTemplates().first;
    if (!mounted) return;
    if (templates.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nenhum template salvo ainda.')),
      );
      return;
    }
    final selected = await showDialog<TemplateComItens>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Carregar template'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: templates.length,
            itemBuilder: (_, i) {
              final t = templates[i];
              return ListTile(
                title: Text(t.template.nome),
                subtitle: Text('${t.itens.length} medicamento(s)'),
                onTap: () => Navigator.pop(ctx, t),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
    if (selected == null) return;
    setState(() {
      final via = selected.template.viaAdministracao;
      if (via != null && _vias.contains(via)) {
        _viaSelected = via;
        _viaOutra = false;
      } else if (via != null) {
        _viaOutra = true;
        _viaOutraCtrl.text = via;
      }
      _obsCtrl.text = selected.template.observacoes ?? '';
      _itens
        ..clear()
        ..addAll(
          selected.itens.map(
            (i) => _ItemLocal(
              medicamento: i.medicamento,
              dose: i.dose,
              frequencia: i.frequencia,
              duracao: i.duracao,
              observacoes: i.observacoes,
            ),
          ),
        );
    });
  }

  void _openAddMedSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AddMedicamentoSheet(
        petPeso: _petPeso,
        onAdd: (item) => setState(() => _itens.add(item)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Receituário'),
        actions: [
          TextButton.icon(
            onPressed: _loadTemplate,
            icon: const Icon(Icons.bookmark_outline),
            label: const Text('Template'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Via de administração',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              ..._vias.map(
                (via) => ChoiceChip(
                  label: Text(via),
                  selected: _viaSelected == via && !_viaOutra,
                  onSelected: (_) => setState(() {
                    _viaSelected = via;
                    _viaOutra = false;
                  }),
                ),
              ),
              ChoiceChip(
                label: const Text('Outro'),
                selected: _viaOutra,
                onSelected: (_) => setState(() {
                  _viaOutra = true;
                  _viaSelected = null;
                }),
              ),
            ],
          ),
          if (_viaOutra)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: TextField(
                controller: _viaOutraCtrl,
                decoration: const InputDecoration(
                  labelText: 'Especificar via de administração',
                ),
                autofocus: true,
              ),
            ),
          const SizedBox(height: 16),
          Text(
            'Medicamentos',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (_itens.isNotEmpty) ...[
            ..._itens.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.medication_outlined,
                    color: Colors.teal,
                  ),
                  title: Text(
                    item.medicamento,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text([
                    item.dose,
                    if (item.frequencia != null) item.frequencia!,
                    if (item.duracao != null) 'por ${item.duracao}',
                  ].join(' · ')),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => setState(() => _itens.removeAt(i)),
                  ),
                ),
              );
            }),
            const SizedBox(height: 8),
          ],
          OutlinedButton.icon(
            onPressed: _openAddMedSheet,
            icon: const Icon(Icons.add),
            label: const Text('Adicionar Medicamento'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _obsCtrl,
            decoration: const InputDecoration(
              labelText: 'Observações / Instruções gerais',
              hintText: 'ex: Administrar com alimento. Retornar em 7 dias.',
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _saving ? null : _saveAsTemplate,
                  icon: const Icon(Icons.bookmark_add_outlined, size: 18),
                  label: const Text('Salvar como template'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Salvar Receituário'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _AddMedicamentoSheet extends StatefulWidget {
  const _AddMedicamentoSheet({
    required this.onAdd,
    this.petPeso,
  });

  final ValueChanged<_ItemLocal> onAdd;
  final double? petPeso;

  @override
  State<_AddMedicamentoSheet> createState() => _AddMedicamentoSheetState();
}

class _AddMedicamentoSheetState extends State<_AddMedicamentoSheet> {
  final _searchCtrl = TextEditingController();
  final _medNomeCtrl = TextEditingController();
  final _doseCtrl = TextEditingController();
  final _freqCtrl = TextEditingController();
  final _durCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();

  List<MedicamentosTableData> _results = [];
  String? _doseSugerida;
  bool _searchMode = true;

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchCtrl.removeListener(_onSearch);
    _searchCtrl.dispose();
    _medNomeCtrl.dispose();
    _doseCtrl.dispose();
    _freqCtrl.dispose();
    _durCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSearch() async {
    final query = _searchCtrl.text.trim();
    if (query.length < 2) {
      setState(() => _results = []);
      return;
    }
    final repo = context.read<IMedicamentoRepository>();
    final results = await repo.search(query);
    if (mounted) setState(() => _results = results);
  }

  String _calcDose(String dosagemStr, double peso) {
    final range = RegExp(r'([\d.]+)[–\-]([\d.]+)\s*mg/kg');
    final single = RegExp(r'([\d.]+)\s*mg/kg');

    final rangeMatch = range.firstMatch(dosagemStr);
    if (rangeMatch != null) {
      final min = double.parse(rangeMatch.group(1)!);
      final max = double.parse(rangeMatch.group(2)!);
      return '${(min * peso).toStringAsFixed(1)}–${(max * peso).toStringAsFixed(1)} mg '
          '($min–$max mg/kg × ${peso.toStringAsFixed(1)} kg)';
    }

    final singleMatch = single.firstMatch(dosagemStr);
    if (singleMatch != null) {
      final dose = double.parse(singleMatch.group(1)!);
      return '${(dose * peso).toStringAsFixed(1)} mg '
          '($dose mg/kg × ${peso.toStringAsFixed(1)} kg)';
    }

    return dosagemStr;
  }

  void _selectMedicamento(MedicamentosTableData med) {
    setState(() {
      _searchMode = false;
      _medNomeCtrl.text = med.nome;
      _freqCtrl.text = med.frequencia ?? '';
      if (widget.petPeso != null) {
        _doseSugerida = _calcDose(med.dosagem, widget.petPeso!);
        _doseCtrl.text = _doseSugerida!.split(' (').first;
      } else {
        _doseCtrl.text = med.dosagem;
        _doseSugerida = null;
      }
    });
  }

  void _add() {
    if (_medNomeCtrl.text.trim().isEmpty || _doseCtrl.text.trim().isEmpty) {
      return;
    }
    widget.onAdd(
      _ItemLocal(
        medicamento: _medNomeCtrl.text.trim(),
        dose: _doseCtrl.text.trim(),
        frequencia:
            _freqCtrl.text.trim().isEmpty ? null : _freqCtrl.text.trim(),
        duracao: _durCtrl.text.trim().isEmpty ? null : _durCtrl.text.trim(),
        observacoes:
            _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim(),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      expand: false,
      builder: (ctx, scrollCtrl) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: ListView(
          controller: scrollCtrl,
          children: [
            Text(
              'Adicionar Medicamento',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            if (_searchMode) ...[
              TextField(
                controller: _searchCtrl,
                decoration: const InputDecoration(
                  labelText: 'Buscar na base de dados',
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Digite o nome do medicamento...',
                ),
                autofocus: true,
              ),
              if (_results.isNotEmpty) ...[
                const SizedBox(height: 8),
                ..._results.map(
                  (med) => ListTile(
                    title: Text(med.nome),
                    subtitle: Text('${med.classe ?? ''} · ${med.dosagem}'),
                    onTap: () => _selectMedicamento(med),
                  ),
                ),
                const Divider(),
              ],
              TextButton.icon(
                onPressed: () => setState(() {
                  _searchMode = false;
                  _medNomeCtrl.text = _searchCtrl.text;
                }),
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Adicionar manualmente'),
              ),
            ] else ...[
              if (_doseSugerida != null)
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.teal.withAlpha(25),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.teal.withAlpha(80)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calculate_outlined,
                        color: Colors.teal,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Dose calculada: $_doseSugerida',
                          style:
                              const TextStyle(fontSize: 12, color: Colors.teal),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              TextField(
                controller: _medNomeCtrl,
                decoration:
                    const InputDecoration(labelText: 'Medicamento *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _doseCtrl,
                decoration: const InputDecoration(
                  labelText: 'Dose *',
                  hintText: 'ex: 165 mg ou ¾ comprimido',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _freqCtrl,
                decoration: const InputDecoration(
                  labelText: 'Frequência',
                  hintText: 'ex: 2x ao dia',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _durCtrl,
                decoration: const InputDecoration(
                  labelText: 'Duração',
                  hintText: 'ex: 7 dias',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _obsCtrl,
                decoration: const InputDecoration(
                  labelText: 'Observações',
                  hintText: 'ex: Administrar com alimento',
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _searchMode = true),
                      child: const Text('← Voltar'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      onPressed: _add,
                      child: const Text('Adicionar'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
