import 'package:drift/drift.dart';
import 'prontuarios_table.dart';

class ReceituarioTable extends Table {
  @override
  String get tableName => 'receituario';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get prontuarioId =>
      integer().references(ProntuariosTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get viaAdministracao => text().nullable()();
  TextColumn get observacoes => text().nullable()();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
}
