import 'package:drift/drift.dart';
import '../../core/database/app_database.dart';

class ReceituarioComItens {
  const ReceituarioComItens({required this.receituario, required this.itens});

  final ReceituarioTableData receituario;
  final List<ReceituarioItemTableData> itens;
}

class TemplateComItens {
  const TemplateComItens({required this.template, required this.itens});

  final TemplateReceituarioTableData template;
  final List<TemplateReceituarioItemTableData> itens;
}

abstract interface class IReceituarioRepository {
  Stream<ReceituarioComItens?> watchByProntuario(int prontuarioId);
  Future<int> upsertReceituario(
    ReceituarioTableCompanion data,
    List<ReceituarioItemTableCompanion> itens,
  );
  Future<void> deleteReceituario(int id);
  Stream<List<TemplateComItens>> watchTemplates();
  Future<void> saveTemplate(String nome, ReceituarioComItens receituario);
  Future<void> deleteTemplate(int id);
}

class ReceituarioRepository implements IReceituarioRepository {
  const ReceituarioRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<ReceituarioComItens?> watchByProntuario(int prontuarioId) {
    final recStream = (_db.select(_db.receituarioTable)
          ..where((t) => t.prontuarioId.equals(prontuarioId))
          ..limit(1))
        .watchSingleOrNull();

    return recStream.asyncExpand((rec) {
      if (rec == null) return Stream.value(null);
      return (_db.select(_db.receituarioItemTable)
            ..where((t) => t.receituarioId.equals(rec.id))
            ..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .watch()
          .map((itens) => ReceituarioComItens(receituario: rec, itens: itens));
    });
  }

  @override
  Future<int> upsertReceituario(
    ReceituarioTableCompanion data,
    List<ReceituarioItemTableCompanion> itens,
  ) async {
    await (_db.delete(_db.receituarioTable)
          ..where((t) => t.prontuarioId.equals(data.prontuarioId.value)))
        .go();

    final id = await _db.into(_db.receituarioTable).insert(data);
    for (final item in itens) {
      await _db.into(_db.receituarioItemTable).insert(
            item.copyWith(receituarioId: Value(id)),
          );
    }
    return id;
  }

  @override
  Future<void> deleteReceituario(int id) =>
      (_db.delete(_db.receituarioTable)..where((t) => t.id.equals(id))).go();

  @override
  Stream<List<TemplateComItens>> watchTemplates() {
    return _db.select(_db.templateReceituarioTable).watch().asyncExpand(
      (templates) async* {
        final result = <TemplateComItens>[];
        for (final t in templates) {
          final itens = await (_db.select(_db.templateReceituarioItemTable)
                ..where((i) => i.templateId.equals(t.id))
                ..orderBy([(i) => OrderingTerm.asc(i.id)]))
              .get();
          result.add(TemplateComItens(template: t, itens: itens));
        }
        yield result;
      },
    );
  }

  @override
  Future<void> saveTemplate(String nome, ReceituarioComItens receituario) async {
    final templateId = await _db.into(_db.templateReceituarioTable).insert(
          TemplateReceituarioTableCompanion.insert(
            nome: nome,
            viaAdministracao: Value(receituario.receituario.viaAdministracao),
            observacoes: Value(receituario.receituario.observacoes),
          ),
        );
    for (final item in receituario.itens) {
      await _db.into(_db.templateReceituarioItemTable).insert(
            TemplateReceituarioItemTableCompanion.insert(
              templateId: templateId,
              medicamento: item.medicamento,
              dose: item.dose,
              frequencia: Value(item.frequencia),
              duracao: Value(item.duracao),
              observacoes: Value(item.observacoes),
            ),
          );
    }
  }

  @override
  Future<void> deleteTemplate(int id) =>
      (_db.delete(_db.templateReceituarioTable)
            ..where((t) => t.id.equals(id)))
          .go();
}
