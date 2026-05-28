import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/agendamentos_table.dart';
import 'tables/clientes_table.dart';
import 'tables/exames_table.dart';
import 'tables/medicamentos_table.dart';
import 'tables/pets_table.dart';
import 'tables/prontuarios_table.dart';
import 'tables/receituario_item_table.dart';
import 'tables/receituario_table.dart';
import 'tables/template_receituario_item_table.dart';
import 'tables/template_receituario_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    ClientesTable,
    PetsTable,
    AgendamentosTable,
    ProntuariosTable,
    MedicamentosTable,
    ExamesTable,
    ReceituarioTable,
    ReceituarioItemTable,
    TemplateReceituarioTable,
    TemplateReceituarioItemTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(prontuariosTable, prontuariosTable.peso);
        await m.addColumn(prontuariosTable, prontuariosTable.vacinasAplicadas);
        await m.createTable(examesTable);
      }
      if (from < 3) {
        await m.createTable(receituarioTable);
        await m.createTable(receituarioItemTable);
        await m.createTable(templateReceituarioTable);
        await m.createTable(templateReceituarioItemTable);
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'vet_volante.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
