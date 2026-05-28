import 'package:drift/drift.dart';

class TemplateReceituarioTable extends Table {
  @override
  String get tableName => 'templates_receituario';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get viaAdministracao => text().nullable()();
  TextColumn get observacoes => text().nullable()();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
}
