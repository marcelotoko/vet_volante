import 'package:drift/drift.dart';

/// Tabela de tutores/clientes dos pets.
class ClientesTable extends Table {
  @override
  String get tableName => 'clientes';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get telefone => text()();
  TextColumn get bairro => text()();
  TextColumn get cidade => text().withDefault(const Constant('São Paulo'))();
  TextColumn get endereco => text().nullable()();
  TextColumn get observacoes => text().nullable()();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get atualizadoEm => dateTime().withDefault(currentDateAndTime)();
}
