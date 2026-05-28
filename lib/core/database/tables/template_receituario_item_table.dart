import 'package:drift/drift.dart';
import 'template_receituario_table.dart';

class TemplateReceituarioItemTable extends Table {
  @override
  String get tableName => 'templates_receituario_itens';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get templateId =>
      integer().references(TemplateReceituarioTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get medicamento => text()();
  TextColumn get dose => text()();
  TextColumn get frequencia => text().nullable()();
  TextColumn get duracao => text().nullable()();
  TextColumn get observacoes => text().nullable()();
}
