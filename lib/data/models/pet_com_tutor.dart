import '../../core/database/app_database.dart';

/// Resultado de busca unificada: pet com dados do tutor.
class PetComTutor {
  const PetComTutor({required this.pet, required this.tutor});

  final PetsTableData pet;
  final ClientesTableData tutor;
}
