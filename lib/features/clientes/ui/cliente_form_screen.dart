import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/cliente_repository.dart';

class ClienteFormScreen extends StatefulWidget {
  const ClienteFormScreen({this.clienteId, super.key});

  final int? clienteId;

  @override
  State<ClienteFormScreen> createState() => _ClienteFormScreenState();
}

class _ClienteFormScreenState extends State<ClienteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _telefoneCtrl = TextEditingController();
  final _bairroCtrl = TextEditingController();
  final _enderecoCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();
  bool _saving = false;

  bool get _isEditing => widget.clienteId != null;

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _telefoneCtrl.dispose();
    _bairroCtrl.dispose();
    _enderecoCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final repo = context.read<IClienteRepository>();
    final companion = ClientesTableCompanion(
      id: _isEditing ? Value(widget.clienteId!) : const Value.absent(),
      nome: Value(_nomeCtrl.text.trim()),
      telefone: Value(_telefoneCtrl.text.trim()),
      bairro: Value(_bairroCtrl.text.trim()),
      endereco: Value(_enderecoCtrl.text.trim().isEmpty
          ? null
          : _enderecoCtrl.text.trim()),
      observacoes: Value(
          _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim()),
    );

    if (_isEditing) {
      await repo.update(companion);
    } else {
      await repo.insert(companion);
    }

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Cliente' : 'Novo Cliente'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Field(
              controller: _nomeCtrl,
              label: 'Nome completo',
              validator: (v) => (v?.isEmpty ?? true) ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 12),
            _Field(
              controller: _telefoneCtrl,
              label: 'Telefone / WhatsApp',
              keyboardType: TextInputType.phone,
              validator: (v) => (v?.isEmpty ?? true) ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 12),
            _Field(
              controller: _bairroCtrl,
              label: 'Bairro',
              validator: (v) => (v?.isEmpty ?? true) ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 12),
            _Field(controller: _enderecoCtrl, label: 'Endereço (opcional)'),
            const SizedBox(height: 12),
            _Field(
              controller: _obsCtrl,
              label: 'Observações (opcional)',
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
                  : const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    this.validator,
    this.keyboardType,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
    );
  }
}
