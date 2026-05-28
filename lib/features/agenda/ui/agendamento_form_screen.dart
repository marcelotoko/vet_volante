import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/agendamento_repository.dart';
import '../../../data/repositories/cliente_repository.dart';
import '../../../data/repositories/pet_repository.dart';

class AgendamentoFormScreen extends StatefulWidget {
  const AgendamentoFormScreen({this.dataInicial, super.key});

  final DateTime? dataInicial;

  @override
  State<AgendamentoFormScreen> createState() => _AgendamentoFormScreenState();
}

class _AgendamentoFormScreenState extends State<AgendamentoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _motivoCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();

  DateTime _dataHora = DateTime.now();
  ClientesTableData? _clienteSelecionado;
  PetsTableData? _petSelecionado;
  List<ClientesTableData> _clientes = [];
  List<PetsTableData> _petsDoCliente = [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.dataInicial != null) {
      final d = widget.dataInicial!;
      final agora = TimeOfDay.now();
      _dataHora = DateTime(d.year, d.month, d.day, agora.hour, agora.minute);
    }
    _loadClientes();
  }

  @override
  void dispose() {
    _motivoCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadClientes() async {
    final repo = context.read<IClienteRepository>();
    final lista = await repo.watchAll().first;
    if (mounted) setState(() => _clientes = lista);
  }

  Future<void> _onClienteChanged(ClientesTableData? cliente) async {
    setState(() {
      _clienteSelecionado = cliente;
      _petSelecionado = null;
      _petsDoCliente = [];
    });
    if (cliente == null) return;

    final repo = context.read<IPetRepository>();
    final pets = await repo.watchByCliente(cliente.id).first;
    if (mounted) setState(() => _petsDoCliente = pets);
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataHora,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      locale: const Locale('pt', 'BR'),
    );
    if (picked == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dataHora),
    );
    if (time == null || !mounted) return;

    setState(() {
      _dataHora = DateTime(
        picked.year,
        picked.month,
        picked.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final repo = context.read<IAgendamentoRepository>();
    await repo.insert(
      AgendamentosTableCompanion(
        clienteId: Value(_clienteSelecionado!.id),
        petId: Value(_petSelecionado!.id),
        dataHora: Value(_dataHora),
        bairro: Value(_clienteSelecionado!.bairro),
        endereco: Value(_clienteSelecionado!.endereco),
        motivoConsulta: Value(
          _motivoCtrl.text.trim().isEmpty ? null : _motivoCtrl.text.trim(),
        ),
        observacoes: Value(
          _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim(),
        ),
      ),
    );

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final fmtData = DateFormat("EEE, dd 'de' MMM 'de' yyyy", 'pt_BR');
    final fmtHora = DateFormat('HH:mm', 'pt_BR');

    return Scaffold(
      appBar: AppBar(title: const Text('Novo Agendamento')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ── Data e hora ─────────────────────────────────────────────
            _SectionTitle('Data e Hora'),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(8),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Data e hora do atendimento',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                  suffixIcon: Icon(Icons.arrow_drop_down),
                ),
                child: Text(
                  '${fmtData.format(_dataHora)}  ·  ${fmtHora.format(_dataHora)}',
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Cliente ──────────────────────────────────────────────────
            _SectionTitle('Tutor e Pet'),
            DropdownButtonFormField<ClientesTableData>(
              initialValue: _clienteSelecionado,
              decoration: const InputDecoration(
                labelText: 'Tutor',
                prefixIcon: Icon(Icons.person_outline),
              ),
              hint: const Text('Selecione o tutor'),
              items: _clientes
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text('${c.nome}  ·  ${c.bairro}'),
                    ),
                  )
                  .toList(),
              onChanged: _onClienteChanged,
              validator: (v) => v == null ? 'Selecione o tutor' : null,
            ),
            const SizedBox(height: 12),

            // ── Pet ──────────────────────────────────────────────────────
            DropdownButtonFormField<PetsTableData>(
              initialValue: _petSelecionado,
              decoration: InputDecoration(
                labelText: 'Pet',
                prefixIcon: const Icon(Icons.pets),
                hintText: _clienteSelecionado == null
                    ? 'Selecione o tutor primeiro'
                    : _petsDoCliente.isEmpty
                        ? 'Nenhum pet cadastrado'
                        : null,
              ),
              hint: Text(
                _clienteSelecionado == null
                    ? 'Selecione o tutor primeiro'
                    : 'Selecione o pet',
              ),
              items: _petsDoCliente
                  .map(
                    (p) => DropdownMenuItem(
                      value: p,
                      child: Text(
                        '${p.especie == 'gato' ? '🐈' : '🐕'} ${p.nome}'
                        '${p.raca != null ? '  ·  ${p.raca}' : ''}',
                      ),
                    ),
                  )
                  .toList(),
              onChanged: _clienteSelecionado == null
                  ? null
                  : (v) => setState(() => _petSelecionado = v),
              validator: (v) => v == null ? 'Selecione o pet' : null,
            ),
            const SizedBox(height: 16),

            // ── Consulta ─────────────────────────────────────────────────
            _SectionTitle('Consulta'),
            TextFormField(
              controller: _motivoCtrl,
              decoration: const InputDecoration(
                labelText: 'Motivo da consulta',
                prefixIcon: Icon(Icons.medical_services_outlined),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _obsCtrl,
              decoration: const InputDecoration(
                labelText: 'Observações (opcional)',
                prefixIcon: Icon(Icons.notes_outlined),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),

            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.check),
              label: const Text('Confirmar Agendamento'),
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
