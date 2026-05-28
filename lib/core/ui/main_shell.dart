import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_router.dart';

/// Shell com a barra de navegação inferior persistente.
class MainShell extends StatelessWidget {
  const MainShell({required this.child, super.key});

  final Widget child;

  static const _tabs = [
    (
      icon: Icons.calendar_today_outlined,
      label: 'Agenda',
      route: AppRoutes.agenda,
    ),
    (
      icon: Icons.people_outline,
      label: 'Clientes',
      route: AppRoutes.clientes,
    ),
    (
      icon: Icons.medication_outlined,
      label: 'Dosagens',
      route: AppRoutes.dosagens,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _tabs.indexWhere((t) => location.startsWith(t.route));

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex < 0 ? 0 : currentIndex,
        onDestinationSelected: (index) {
          if (index < _tabs.length) {
            context.go(_tabs[index].route);
          } else {
            context.push(AppRoutes.configuracoes);
          }
        },
        destinations: [
          ..._tabs.map(
            (t) => NavigationDestination(icon: Icon(t.icon), label: t.label),
          ),
          const NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Config',
          ),
        ],
      ),
    );
  }
}
