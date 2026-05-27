import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/agendamentos_table.dart';
import 'tables/clientes_table.dart';
import 'tables/medicamentos_table.dart';
import 'tables/pets_table.dart';
import 'tables/prontuarios_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    ClientesTable,
    PetsTable,
    AgendamentosTable,
    ProntuariosTable,
    MedicamentosTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'vet_volante.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
