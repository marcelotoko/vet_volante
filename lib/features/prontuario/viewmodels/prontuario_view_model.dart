import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/prontuario_repository.dart';

class ProntuarioViewModel extends ChangeNotifier {
  ProntuarioViewModel(this._repo, this.petId) {
    _repo.watchByPet(petId).listen(
      (list) {
        _prontuarios = list;
        notifyListeners();
      },
    );
  }

  final IProntuarioRepository _repo;
  final int petId;

  List<ProntuariosTableData> _prontuarios = [];
  List<ProntuariosTableData> get prontuarios => _prontuarios;

  Future<void> delete(int id) => _repo.delete(id);
}
