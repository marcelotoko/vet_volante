import 'package:drift/drift.dart';
import 'receituario_table.dart';

class ReceituarioItemTable extends Table {
  @override
  String get tableName => 'receituario_itens';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get receituarioId =>
      integer().references(ReceituarioTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get medicamento => text()();
  TextColumn get dose => text()();
  TextColumn get frequencia => text().nullable()();
  TextColumn get duracao => text().nullable()();
  TextColumn get observacoes => text().nullable()();
}
