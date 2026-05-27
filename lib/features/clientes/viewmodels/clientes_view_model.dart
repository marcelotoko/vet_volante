import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../../data/models/pet_com_tutor.dart';
import '../../../data/repositories/cliente_repository.dart';
import '../../../data/repositories/pet_repository.dart';

class ClientesViewModel extends ChangeNotifier {
  ClientesViewModel(this._clienteRepo, this._petRepo) {
    _clienteRepo.watchAll().listen(
      (list) {
        _clientes = list;
        if (_searchQuery.isEmpty) notifyListeners();
      },
    );
  }

  final IClienteRepository _clienteRepo;
  final IPetRepository _petRepo;

  List<ClientesTableData> _clientes = [];
  List<PetComTutor> _petResults = [];
  String _searchQuery = '';
  bool _isSearching = false;

  List<ClientesTableData> get clientes => _clientes;
  List<PetComTutor> get petResults => _petResults;
  String get searchQuery => _searchQuery;
  bool get isSearching => _isSearching;
  bool get hasQuery => _searchQuery.isNotEmpty;

  Future<void> search(String query) async {
    _searchQuery = query;
    if (query.trim().length < 2) {
      _petResults = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    _petResults = await _petRepo.searchComTutor(query.trim());
    _isSearching = false;
    notifyListeners();
  }

  Future<void> delete(int id) => _clienteRepo.delete(id);
}
