import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../models/pet_com_tutor.dart';

abstract interface class IPetRepository {
  Stream<List<PetsTableData>> watchByCliente(int clienteId);
  Future<PetsTableData?> fetchById(int id);
  Future<List<PetComTutor>> searchComTutor(String query);
  Future<int> insert(PetsTableCompanion data);
  Future<void> update(PetsTableCompanion data);
  Future<void> delete(int id);
}

class PetRepository implements IPetRepository {
  const PetRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<PetsTableData>> watchByCliente(int clienteId) =>
      (_db.select(_db.petsTable)
            ..where((t) => t.clienteId.equals(clienteId))
            ..orderBy([(t) => OrderingTerm.asc(t.nome)]))
          .watch();

  @override
  Future<PetsTableData?> fetchById(int id) =>
      (_db.select(_db.petsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  @override
  Future<List<PetComTutor>> searchComTutor(String query) async {
    final q = '%${query.toLowerCase()}%';
    final rows = await (_db.select(_db.petsTable).join([
      innerJoin(
        _db.clientesTable,
        _db.clientesTable.id.equalsExp(_db.petsTable.clienteId),
      ),
    ])
          ..where(
            _db.petsTable.nome.lower().like(q) |
                _db.clientesTable.nome.lower().like(q),
          )
          ..orderBy([OrderingTerm.asc(_db.petsTable.nome)]))
        .get();

    return rows.map((row) {
      return PetComTutor(
        pet: row.readTable(_db.petsTable),
        tutor: row.readTable(_db.clientesTable),
      );
    }).toList();
  }

  @override
  Future<int> insert(PetsTableCompanion data) =>
      _db.into(_db.petsTable).insert(data);

  @override
  Future<void> update(PetsTableCompanion data) =>
      (_db.update(_db.petsTable)..where((t) => t.id.equals(data.id.value)))
          .write(data);

  @override
  Future<void> delete(int id) =>
      (_db.delete(_db.petsTable)..where((t) => t.id.equals(id))).go();
}
