import 'package:go_router/go_router.dart';

import '../../features/agenda/ui/agenda_screen.dart';
import '../../features/agenda/ui/agendamento_form_screen.dart';
import '../../features/clientes/ui/cliente_detalhe_screen.dart';
import '../../features/clientes/ui/cliente_form_screen.dart';
import '../../features/clientes/ui/clientes_screen.dart';
import '../../features/configuracoes/ui/configuracoes_screen.dart';
import '../../features/dosagens/ui/dosagens_screen.dart';
import '../../features/pets/ui/pet_form_screen.dart';
import '../../features/prontuario/ui/prontuario_detalhe_screen.dart';
import '../../features/prontuario/ui/prontuario_form_screen.dart';
import '../../features/prontuario/ui/prontuario_screen.dart';
import '../../features/receituario/ui/receituario_form_screen.dart';
import '../ui/main_shell.dart';

/// Rotas nomeadas do app.
abstract final class AppRoutes {
  static const agenda = '/agenda';
  static const agendamentoNovo = '/agenda/novo';
  static const clientes = '/clientes';
  static const clienteNovo = '/clientes/novo';
  static const clienteDetalhe = '/clientes/:id';
  static const clienteEditar = '/clientes/:id/editar';
  static const petNovo = '/clientes/:clienteId/pets/novo';
  static const petEditar = '/clientes/:clienteId/pets/:petId/editar';
  static const prontuario = '/pets/:petId/prontuario';
  static const prontuarioNovo = '/pets/:petId/prontuario/novo';
  static const prontuarioDetalhe = '/pets/:petId/prontuario/:prontuarioId';
  static const dosagens = '/dosagens';
  static const receituario = '/receituario/:prontuarioId/:petId';
  static const configuracoes = '/configuracoes';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.agenda,
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.agenda,
          builder: (context, state) => const AgendaScreen(),
          routes: [
            GoRoute(
              path: 'novo',
              builder: (context, state) => const AgendamentoFormScreen(),
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.clientes,
          builder: (context, state) => const ClientesScreen(),
          routes: [
            GoRoute(
              path: 'novo',
              builder: (context, state) => const ClienteFormScreen(),
            ),
            GoRoute(
              path: ':id',
              builder: (context, state) => ClienteDetalheScreen(
                clienteId: int.parse(state.pathParameters['id'] ?? '0'),
              ),
              routes: [
                GoRoute(
                  path: 'editar',
                  builder: (context, state) => ClienteFormScreen(
                    clienteId: int.tryParse(state.pathParameters['id'] ?? ''),
                  ),
                ),
                GoRoute(
                  path: 'pets/novo',
                  builder: (context, state) => PetFormScreen(
                    clienteId: int.parse(state.pathParameters['id'] ?? '0'),
                  ),
                ),
                GoRoute(
                  path: 'pets/:petId/editar',
                  builder: (context, state) => PetFormScreen(
                    clienteId: int.parse(state.pathParameters['id'] ?? '0'),
                    petId: int.tryParse(state.pathParameters['petId'] ?? ''),
                  ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.dosagens,
          builder: (context, state) => const DosagemScreen(),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.prontuario,
      builder: (context, state) => ProntuarioScreen(
        petId: int.parse(state.pathParameters['petId'] ?? '0'),
      ),
    ),
    GoRoute(
      path: AppRoutes.prontuarioNovo,
      builder: (context, state) => ProntuarioFormScreen(
        petId: int.parse(state.pathParameters['petId'] ?? '0'),
      ),
    ),
    GoRoute(
      path: AppRoutes.prontuarioDetalhe,
      builder: (context, state) => ProntuarioDetalheScreen(
        petId: int.parse(state.pathParameters['petId'] ?? '0'),
        prontuarioId:
            int.parse(state.pathParameters['prontuarioId'] ?? '0'),
      ),
    ),
    GoRoute(
      path: '/receituario/:prontuarioId/:petId',
      builder: (context, state) => ReceituarioFormScreen(
        prontuarioId:
            int.parse(state.pathParameters['prontuarioId'] ?? '0'),
        petId: int.parse(state.pathParameters['petId'] ?? '0'),
      ),
    ),
    GoRoute(
      path: '/configuracoes',
      builder: (context, state) => const ConfiguracoesScreen(),
    ),
  ],
);
