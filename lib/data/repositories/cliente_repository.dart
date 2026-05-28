import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';

abstract interface class IClienteRepository {
  Stream<List<ClientesTableData>> watchAll();
  Future<List<ClientesTableData>> fetchByBairro(String bairro);
  Future<ClientesTableData?> fetchById(int id);
  Future<int> insert(ClientesTableCompanion data);
  Future<void> update(ClientesTableCompanion data);
  Future<void> delete(int id);
}

class ClienteRepository implements IClienteRepository {
  const ClienteRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ClientesTableData>> watchAll() =>
      (_db.select(_db.clientesTable)
            ..orderBy([(t) => OrderingTerm.asc(t.nome)]))
          .watch();

  @override
  Future<List<ClientesTableData>> fetchByBairro(String bairro) =>
      (_db.select(_db.clientesTable)
            ..where((t) => t.bairro.equals(bairro))
            ..orderBy([(t) => OrderingTerm.asc(t.nome)]))
          .get();

  @override
  Future<ClientesTableData?> fetchById(int id) =>
      (_db.select(_db.clientesTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  @override
  Future<int> insert(ClientesTableCompanion data) =>
      _db.into(_db.clientesTable).insert(data);

  @override
  Future<void> update(ClientesTableCompanion data) =>
      (_db.update(_db.clientesTable)
            ..where((t) => t.id.equals(data.id.value)))
          .write(data);

  @override
  Future<void> delete(int id) =>
      (_db.delete(_db.clientesTable)..where((t) => t.id.equals(id))).go();
}
