import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/pet_repository.dart';

class PetsViewModel extends ChangeNotifier {
  PetsViewModel(this._repo, this.clienteId) {
    _repo.watchByCliente(clienteId).listen(
      (list) {
        _pets = list;
        notifyListeners();
      },
    );
  }

  final IPetRepository _repo;
  final int clienteId;

  List<PetsTableData> _pets = [];
  List<PetsTableData> get pets => _pets;

  Future<void> delete(int petId) => _repo.delete(petId);
}
