import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/database/app_database.dart';
import 'core/database/medicamentos_seed.dart';
import 'core/router/app_router.dart';
import 'core/services/vet_perfil_service.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/agendamento_repository.dart';
import 'data/repositories/cliente_repository.dart';
import 'data/repositories/exame_repository.dart';
import 'data/repositories/medicamento_repository.dart';
import 'data/repositories/pet_repository.dart';
import 'data/repositories/prontuario_repository.dart';
import 'data/repositories/receituario_repository.dart';
import 'features/agenda/viewmodels/agenda_view_model.dart';
import 'features/clientes/viewmodels/clientes_view_model.dart';
import 'features/dosagens/viewmodels/dosagem_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  await MedicamentosSeed.populate(db);
  runApp(VetVolanteApp(db: db));
}

class VetVolanteApp extends StatelessWidget {
  const VetVolanteApp({required this.db, super.key});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Database
        Provider.value(value: db),

        // Repositories
        Provider<IClienteRepository>(
          create: (_) => ClienteRepository(db),
        ),
        Provider<IPetRepository>(
          create: (_) => PetRepository(db),
        ),
        Provider<IAgendamentoRepository>(
          create: (_) => AgendamentoRepository(db),
        ),
        Provider<IProntuarioRepository>(
          create: (_) => ProntuarioRepository(db),
        ),
        Provider<IMedicamentoRepository>(
          create: (_) => MedicamentoRepository(db),
        ),
        Provider<IExameRepository>(
          create: (_) => ExameRepository(db),
        ),
        Provider<IReceituarioRepository>(
          create: (_) => ReceituarioRepository(db),
        ),
        ChangeNotifierProvider(create: (_) => VetPerfilService()),

        // ViewModels
        ChangeNotifierProvider(
          create: (ctx) => AgendaViewModel(ctx.read()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => ClientesViewModel(ctx.read(), ctx.read()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => DosagemViewModel(ctx.read()),
        ),
      ],
      child: MaterialApp.router(
        title: 'VetVolante',
        theme: AppTheme.light,
        routerConfig: appRouter,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('pt', 'BR')],
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

