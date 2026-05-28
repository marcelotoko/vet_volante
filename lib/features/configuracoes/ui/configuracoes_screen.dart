import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/services/vet_perfil_service.dart';

class ConfiguracoesScreen extends StatefulWidget {
  const ConfiguracoesScreen({super.key});

  @override
  State<ConfiguracoesScreen> createState() => _ConfiguracoesScreenState();
}

class _ConfiguracoesScreenState extends State<ConfiguracoesScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomeCtrl;
  late final TextEditingController _espCtrl;
  late final TextEditingController _crmvCtrl;
  late final TextEditingController _mapaCtrl;
  late final TextEditingController _telCtrl;
  late final TextEditingController _emailCtrl;
  String? _logoPath;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final perfil = context.read<VetPerfilService>().perfil;
    _nomeCtrl = TextEditingController(text: perfil.nome);
    _espCtrl = TextEditingController(text: perfil.especialidade);
    _crmvCtrl = TextEditingController(text: perfil.crmv);
    _mapaCtrl = TextEditingController(text: perfil.mapa);
    _telCtrl = TextEditingController(text: perfil.telefone);
    _emailCtrl = TextEditingController(text: perfil.email);
    _logoPath = perfil.logoPath;
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _espCtrl.dispose();
    _crmvCtrl.dispose();
    _mapaCtrl.dispose();
    _telCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickLogo() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.isNotEmpty) {
      setState(() => _logoPath = result.files.first.path);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await context.read<VetPerfilService>().save(
          VetPerfil(
            nome: _nomeCtrl.text.trim(),
            especialidade: _espCtrl.text.trim(),
            crmv: _crmvCtrl.text.trim(),
            mapa: _mapaCtrl.text.trim(),
            telefone: _telCtrl.text.trim(),
            email: _emailCtrl.text.trim(),
            logoPath: _logoPath,
          ),
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil salvo com sucesso!')),
      );
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: GestureDetector(
                onTap: _pickLogo,
                child: CircleAvatar(
                  radius: 48,
                  backgroundImage:
                      _logoPath != null ? FileImage(File(_logoPath!)) : null,
                  child: _logoPath == null
                      ? const Icon(Icons.add_a_photo, size: 32)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Toque para adicionar logo',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nomeCtrl,
              decoration: const InputDecoration(labelText: 'Nome completo *'),
              validator: (v) =>
                  (v?.isEmpty ?? true) ? 'Nome é obrigatório' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _espCtrl,
              decoration: const InputDecoration(labelText: 'Especialidade'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _crmvCtrl,
              decoration: const InputDecoration(labelText: 'CRMV *'),
              validator: (v) =>
                  (v?.isEmpty ?? true) ? 'CRMV é obrigatório' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _mapaCtrl,
              decoration:
                  const InputDecoration(labelText: 'MAPA (opcional)'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telCtrl,
              decoration: const InputDecoration(labelText: 'Telefone'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailCtrl,
              decoration: const InputDecoration(labelText: 'E-mail'),
              keyboardType: TextInputType.emailAddress,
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
                  : const Text('Salvar Perfil'),
            ),
          ],
        ),
      ),
    );
  }
}
