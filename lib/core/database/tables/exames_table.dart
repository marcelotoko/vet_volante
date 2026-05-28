import 'package:drift/drift.dart';
import 'prontuarios_table.dart';

class ExamesTable extends Table {
  @override
  String get tableName => 'exames';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get prontuarioId =>
      integer().references(ProntuariosTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get tipo => text()();
  DateTimeColumn get dataRealizacao => dateTime().nullable()();
  TextColumn get caminhoArquivo => text().nullable()();
  TextColumn get tipoArquivo => text().nullable()();
  TextColumn get observacoes => text().nullable()();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
}
