import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VetPerfil {
  const VetPerfil({
    this.nome = '',
    this.especialidade = 'Médica Veterinária',
    this.crmv = '',
    this.mapa = '',
    this.telefone = '',
    this.email = '',
    this.logoPath,
  });

  final String nome;
  final String especialidade;
  final String crmv;
  final String mapa;
  final String telefone;
  final String email;
  final String? logoPath;

  VetPerfil copyWith({
    String? nome,
    String? especialidade,
    String? crmv,
    String? mapa,
    String? telefone,
    String? email,
    String? logoPath,
  }) =>
      VetPerfil(
        nome: nome ?? this.nome,
        especialidade: especialidade ?? this.especialidade,
        crmv: crmv ?? this.crmv,
        mapa: mapa ?? this.mapa,
        telefone: telefone ?? this.telefone,
        email: email ?? this.email,
        logoPath: logoPath ?? this.logoPath,
      );

  bool get isConfigured => nome.isNotEmpty && crmv.isNotEmpty;
}

class VetPerfilService extends ChangeNotifier {
  VetPerfilService() {
    _load();
  }

  VetPerfil _perfil = const VetPerfil();
  VetPerfil get perfil => _perfil;

  static const _kNome = 'vet_nome';
  static const _kEsp = 'vet_especialidade';
  static const _kCrmv = 'vet_crmv';
  static const _kMapa = 'vet_mapa';
  static const _kTel = 'vet_telefone';
  static const _kEmail = 'vet_email';
  static const _kLogo = 'vet_logo_path';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _perfil = VetPerfil(
      nome: prefs.getString(_kNome) ?? '',
      especialidade: prefs.getString(_kEsp) ?? 'Médica Veterinária',
      crmv: prefs.getString(_kCrmv) ?? '',
      mapa: prefs.getString(_kMapa) ?? '',
      telefone: prefs.getString(_kTel) ?? '',
      email: prefs.getString(_kEmail) ?? '',
      logoPath: prefs.getString(_kLogo),
    );
    notifyListeners();
  }

  Future<void> save(VetPerfil perfil) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kNome, perfil.nome);
    await prefs.setString(_kEsp, perfil.especialidade);
    await prefs.setString(_kCrmv, perfil.crmv);
    await prefs.setString(_kMapa, perfil.mapa);
    await prefs.setString(_kTel, perfil.telefone);
    await prefs.setString(_kEmail, perfil.email);
    if (perfil.logoPath != null) {
      await prefs.setString(_kLogo, perfil.logoPath!);
    }
    _perfil = perfil;
    notifyListeners();
  }
}
