import 'package:drift/drift.dart';

import 'agendamentos_table.dart';
import 'pets_table.dart';

/// Tabela de prontuários (registros de consulta).
class ProntuariosTable extends Table {
  @override
  String get tableName => 'prontuarios';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get petId =>
      integer().references(PetsTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get agendamentoId =>
      integer().nullable().references(AgendamentosTable, #id)();
  DateTimeColumn get dataConsulta => dateTime()();

  // Anamnese
  TextColumn get queixaPrincipal => text()();
  BoolColumn get vacinacaoEmDia => boolean().nullable()();
  BoolColumn get vermifugacaoEmDia => boolean().nullable()();
  TextColumn get medicamentosEmUso => text().nullable()();
  TextColumn get doencasAnteriores => text().nullable()();
  TextColumn get sintomas => text().nullable()();
  BoolColumn get alimentacaoNormal => boolean().nullable()();
  BoolColumn get aguaNormal => boolean().nullable()();
  TextColumn get fezes => text().nullable()();

  // Exame físico
  RealColumn get temperatura => real().nullable()();
  TextColumn get mucosas => text().nullable()();
  TextColumn get achados => text().nullable()();

  // Diagnóstico e plano
  TextColumn get hipoteseDiagnostica => text().nullable()();
  TextColumn get medicamentosPrescritos => text().nullable()();
  TextColumn get examesSolicitados => text().nullable()();
  IntColumn get retornoEmDias => integer().nullable()();
  TextColumn get observacoes => text().nullable()();

  // Added in schema v2
  RealColumn get peso => real().nullable()();
  TextColumn get vacinasAplicadas => text().nullable()();

  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
}
