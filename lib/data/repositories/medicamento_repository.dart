import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';

abstract interface class IMedicamentoRepository {
  Stream<List<MedicamentosTableData>> watchAll();
  Future<List<MedicamentosTableData>> search(String query);
  Future<List<MedicamentosTableData>> fetchByEspecie(String especie);
  Future<int> insert(MedicamentosTableCompanion data);
  Future<void> deleteAll();
}

class MedicamentoRepository implements IMedicamentoRepository {
  const MedicamentoRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<MedicamentosTableData>> watchAll() =>
      (_db.select(_db.medicamentosTable)
            ..orderBy([(t) => OrderingTerm.asc(t.nome)]))
          .watch();

  @override
  Future<List<MedicamentosTableData>> search(String query) {
    final q = '%${query.toLowerCase()}%';
    return (_db.select(_db.medicamentosTable)
          ..where(
            (t) =>
                t.nome.lower().like(q) |
                (t.nomeGenerico.lower().like(q)),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.nome)]))
        .get();
  }

  @override
  Future<List<MedicamentosTableData>> fetchByEspecie(String especie) =>
      (_db.select(_db.medicamentosTable)
            ..where(
              (t) => t.especie.equals(especie) | t.especie.equals('ambos'),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.nome)]))
          .get();

  @override
  Future<int> insert(MedicamentosTableCompanion data) =>
      _db.into(_db.medicamentosTable).insert(data);

  @override
  Future<void> deleteAll() => _db.delete(_db.medicamentosTable).go();
}
