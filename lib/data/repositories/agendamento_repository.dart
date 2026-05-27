import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../models/agendamento_com_cliente.dart';

abstract interface class IAgendamentoRepository {
  Stream<List<AgendamentoComCliente>> watchByDataComClientes(DateTime data);
  Stream<List<AgendamentosTableData>> watchProximos();
  Future<int> insert(AgendamentosTableCompanion data);
  Future<void> update(AgendamentosTableCompanion data);
  Future<void> delete(int id);
}

class AgendamentoRepository implements IAgendamentoRepository {
  const AgendamentoRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<AgendamentoComCliente>> watchByDataComClientes(DateTime data) {
    final inicio = DateTime(data.year, data.month, data.day);
    final fim = inicio.add(const Duration(days: 1));

    return (_db.select(_db.agendamentosTable).join([
      innerJoin(
        _db.clientesTable,
        _db.clientesTable.id.equalsExp(_db.agendamentosTable.clienteId),
      ),
    ])
          ..where(
            _db.agendamentosTable.dataHora.isBiggerOrEqualValue(inicio) &
                _db.agendamentosTable.dataHora.isSmallerThanValue(fim),
          )
          ..orderBy([OrderingTerm.asc(_db.agendamentosTable.dataHora)]))
        .watch()
        .map(
          (rows) => rows
              .map(
                (row) => AgendamentoComCliente(
                  agendamento: row.readTable(_db.agendamentosTable),
                  cliente: row.readTable(_db.clientesTable),
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<AgendamentosTableData>> watchProximos() {
    final agora = DateTime.now();
    return (_db.select(_db.agendamentosTable)
          ..where(
            (t) =>
                t.dataHora.isBiggerOrEqualValue(agora) &
                t.status.equals('agendado'),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.dataHora)])
          ..limit(20))
        .watch();
  }

  @override
  Future<int> insert(AgendamentosTableCompanion data) =>
      _db.into(_db.agendamentosTable).insert(data);

  @override
  Future<void> update(AgendamentosTableCompanion data) =>
      (_db.update(_db.agendamentosTable)
            ..where((t) => t.id.equals(data.id.value)))
          .write(data);

  @override
  Future<void> delete(int id) =>
      (_db.delete(_db.agendamentosTable)..where((t) => t.id.equals(id))).go();
}
