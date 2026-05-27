import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/medicamento_repository.dart';

class DosagemViewModel extends ChangeNotifier {
  DosagemViewModel(this._repo);

  final IMedicamentoRepository _repo;

  List<MedicamentosTableData> _resultados = [];
  bool _isSearching = false;
  String _query = '';

  List<MedicamentosTableData> get resultados => _resultados;
  bool get isSearching => _isSearching;
  String get query => _query;

  Future<void> search(String query) async {
    _query = query;
    if (query.trim().length < 2) {
      _resultados = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    _resultados = await _repo.search(query.trim());
    _isSearching = false;
    notifyListeners();
  }
}
