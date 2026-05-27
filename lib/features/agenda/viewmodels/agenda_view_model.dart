import 'package:flutter/material.dart';

import '../../../data/models/agendamento_com_cliente.dart';
import '../../../data/repositories/agendamento_repository.dart';

class AgendaViewModel extends ChangeNotifier {
  AgendaViewModel(this._repo) {
    _selectedDate = _today;
    _listenAgendamentos();
  }

  final IAgendamentoRepository _repo;

  late DateTime _selectedDate;
  List<AgendamentoComCliente> _agendamentos = [];
  bool _isLoading = false;
  String? _error;

  DateTime get selectedDate => _selectedDate;
  List<AgendamentoComCliente> get agendamentos => _agendamentos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void selectDate(DateTime date) {
    _selectedDate = DateTime(date.year, date.month, date.day);
    notifyListeners();
    _listenAgendamentos();
  }

  void nextDay() =>
      selectDate(_selectedDate.add(const Duration(days: 1)));

  void previousDay() =>
      selectDate(_selectedDate.subtract(const Duration(days: 1)));

  void _listenAgendamentos() {
    _isLoading = true;
    notifyListeners();

    _repo.watchByDataComClientes(_selectedDate).listen(
      (list) {
        _agendamentos = list;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (e) {
        _error = e.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }
}
