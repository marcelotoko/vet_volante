import 'package:drift/drift.dart';

/// Banco de medicamentos para consulta offline de dosagens.
class MedicamentosTable extends Table {
  @override
  String get tableName => 'medicamentos';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get nomeGenerico => text().nullable()();
  TextColumn get classe => text().nullable()();

  /// 'cao', 'gato', 'ambos'
  TextColumn get especie => text()();
  TextColumn get dosagem => text()();
  TextColumn get viaAdministracao => text()();
  TextColumn get frequencia => text().nullable()();
  TextColumn get contraindicacoes => text().nullable()();
  TextColumn get observacoes => text().nullable()();
  DateTimeColumn get atualizadoEm => dateTime().withDefault(currentDateAndTime)();
}
