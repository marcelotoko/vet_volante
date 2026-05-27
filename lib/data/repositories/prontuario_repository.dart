import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';

abstract interface class IProntuarioRepository {
  Stream<List<ProntuariosTableData>> watchByPet(int petId);
  Future<int> insert(ProntuariosTableCompanion data);
  Future<void> update(ProntuariosTableCompanion data);
  Future<void> delete(int id);
}

class ProntuarioRepository implements IProntuarioRepository {
  const ProntuarioRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ProntuariosTableData>> watchByPet(int petId) =>
      (_db.select(_db.prontuariosTable)
            ..where((t) => t.petId.equals(petId))
            ..orderBy([(t) => OrderingTerm.desc(t.dataConsulta)]))
          .watch();

  @override
  Future<int> insert(ProntuariosTableCompanion data) =>
      _db.into(_db.prontuariosTable).insert(data);

  @override
  Future<void> update(ProntuariosTableCompanion data) =>
      (_db.update(_db.prontuariosTable)
            ..where((t) => t.id.equals(data.id.value)))
          .write(data);

  @override
  Future<void> delete(int id) =>
      (_db.delete(_db.prontuariosTable)..where((t) => t.id.equals(id))).go();
}
