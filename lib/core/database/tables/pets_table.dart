import 'package:drift/drift.dart';

import 'clientes_table.dart';

/// Tabela de pets (cães e gatos).
class PetsTable extends Table {
  @override
  String get tableName => 'pets';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get clienteId =>
      integer().references(ClientesTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get nome => text()();

  /// 'cao' ou 'gato'
  TextColumn get especie => text()();
  TextColumn get raca => text().nullable()();
  RealColumn get peso => real().nullable()();

  /// 'M' ou 'F'
  TextColumn get sexo => text().nullable()();
  BoolColumn get castrado => boolean().withDefault(const Constant(false))();
  DateTimeColumn get dataNascimento => dateTime().nullable()();
  TextColumn get observacoes => text().nullable()();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
}
