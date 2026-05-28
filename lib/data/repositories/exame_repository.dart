import 'package:drift/drift.dart';
import '../../core/database/app_database.dart';

abstract interface class IExameRepository {
  Stream<List<ExamesTableData>> watchByProntuario(int prontuarioId);
  Future<int> insert(ExamesTableCompanion data);
  Future<void> delete(int id);
}

class ExameRepository implements IExameRepository {
  const ExameRepository(this._db);
  final AppDatabase _db;

  @override
  Stream<List<ExamesTableData>> watchByProntuario(int prontuarioId) =>
      (_db.select(_db.examesTable)
            ..where((t) => t.prontuarioId.equals(prontuarioId))
            ..orderBy([(t) => OrderingTerm.desc(t.criadoEm)]))
          .watch();

  @override
  Future<int> insert(ExamesTableCompanion data) =>
      _db.into(_db.examesTable).insert(data);

  @override
  Future<void> delete(int id) =>
      (_db.delete(_db.examesTable)..where((t) => t.id.equals(id))).go();
}
