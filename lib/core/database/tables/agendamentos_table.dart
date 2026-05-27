import 'package:drift/drift.dart';

import 'clientes_table.dart';
import 'pets_table.dart';

/// Tabela de agendamentos de atendimentos.
class AgendamentosTable extends Table {
  @override
  String get tableName => 'agendamentos';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get clienteId =>
      integer().references(ClientesTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get petId =>
      integer().references(PetsTable, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get dataHora => dateTime()();
  TextColumn get bairro => text()();
  TextColumn get endereco => text().nullable()();

  /// 'agendado', 'concluido', 'cancelado'
  TextColumn get status => text().withDefault(const Constant('agendado'))();
  TextColumn get motivoConsulta => text().nullable()();
  TextColumn get observacoes => text().nullable()();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
}
