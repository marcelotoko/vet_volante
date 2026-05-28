import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/pet_repository.dart';

class PetFormScreen extends StatefulWidget {
  const PetFormScreen({required this.clienteId, this.petId, super.key});

  final int clienteId;
  final int? petId;

  @override
  State<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends State<PetFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _racaCtrl = TextEditingController();
  final _pesoCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();
  String _especie = 'cao';
  String? _sexo;
  bool _castrado = false;
  bool _saving = false;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    if (widget.petId != null) _loadPet();
  }

  Future<void> _loadPet() async {
    final repo = context.read<IPetRepository>();
    final pet = await repo.fetchById(widget.petId!);
    if (pet != null && mounted) {
      setState(() {
        _nomeCtrl.text = pet.nome;
        _racaCtrl.text = pet.raca ?? '';
        _pesoCtrl.text = pet.peso?.toString() ?? '';
        _obsCtrl.text = pet.observacoes ?? '';
        _especie = pet.especie;
        _sexo = pet.sexo;
        _castrado = pet.castrado;
        _loaded = true;
      });
    }
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _racaCtrl.dispose();
    _pesoCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final repo = context.read<IPetRepository>();
    final companion = PetsTableCompanion(
      id: widget.petId != null ? Value(widget.petId!) : const Value.absent(),
      clienteId: Value(widget.clienteId),
      nome: Value(_nomeCtrl.text.trim()),
      especie: Value(_especie),
      raca: Value(_racaCtrl.text.trim().isEmpty ? null : _racaCtrl.text.trim()),
      peso: Value(double.tryParse(_pesoCtrl.text.replaceAll(',', '.'))),
      sexo: Value(_sexo),
      castrado: Value(_castrado),
      observacoes: Value(_obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim()),
    );

    if (widget.petId != null) {
      await repo.update(companion);
    } else {
      await repo.insert(companion);
    }

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.petId != null;
    if (isEditing && !_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Editar Pet')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Pet' : 'Novo Pet'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nomeCtrl,
              decoration: const InputDecoration(labelText: 'Nome do pet'),
              validator: (v) => (v?.isEmpty ?? true) ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _especie,
              decoration: const InputDecoration(labelText: 'Espécie'),
              items: const [
                DropdownMenuItem(value: 'cao', child: Text('🐕 Cão')),
                DropdownMenuItem(value: 'gato', child: Text('🐈 Gato')),
              ],
              onChanged: (v) => setState(() => _especie = v ?? 'cao'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _racaCtrl,
              decoration: const InputDecoration(labelText: 'Raça (opcional)'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _pesoCtrl,
              decoration: const InputDecoration(
                labelText: 'Peso (kg)',
                suffixText: 'kg',
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _sexo,
              decoration: const InputDecoration(labelText: 'Sexo'),
              items: const [
                DropdownMenuItem(value: 'M', child: Text('Macho')),
                DropdownMenuItem(value: 'F', child: Text('Fêmea')),
              ],
              onChanged: (v) => setState(() => _sexo = v),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              title: const Text('Castrado(a)'),
              value: _castrado,
              onChanged: (v) => setState(() => _castrado = v),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _obsCtrl,
              decoration: const InputDecoration(labelText: 'Observações (opcional)'),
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
