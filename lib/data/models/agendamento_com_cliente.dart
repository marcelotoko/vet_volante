import '../../core/database/app_database.dart';

/// Resultado de agendamento enriquecido com dados do cliente.
class AgendamentoComCliente {
  const AgendamentoComCliente({
    required this.agendamento,
    required this.cliente,
  });

  final AgendamentosTableData agendamento;
  final ClientesTableData cliente;
}
