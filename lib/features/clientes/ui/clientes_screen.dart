import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_router.dart';
import '../../../data/models/pet_com_tutor.dart';
import '../viewmodels/clientes_view_model.dart';

class ClientesScreen extends StatefulWidget {
  const ClientesScreen({super.key});

  @override
  State<ClientesScreen> createState() => _ClientesScreenState();
}

class _ClientesScreenState extends State<ClientesScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ClientesViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Clientes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SearchBar(
              controller: _searchCtrl,
              hintText: 'Buscar tutor ou nome do pet...',
              leading: const Icon(Icons.search),
              trailing: [
                if (_searchCtrl.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchCtrl.clear();
                      vm.search('');
                    },
                  ),
              ],
              onChanged: vm.search,
            ),
          ),
          if (vm.isSearching) const LinearProgressIndicator(),
          Expanded(
            child: vm.hasQuery
                ? _SearchResults(results: vm.petResults)
                : _ClientesList(clientes: vm.clientes),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.clienteNovo),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _ClientesList extends StatelessWidget {
  const _ClientesList({required this.clientes});

  final List clientes;

  @override
  Widget build(BuildContext context) {
    if (clientes.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.people_outline, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Nenhum cliente cadastrado.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: clientes.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final c = clientes[index];
        return ListTile(
          leading: CircleAvatar(child: Text(c.nome[0].toUpperCase())),
          title: Text(c.nome),
          subtitle: Text('${c.bairro} · ${c.telefone}'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/clientes/${c.id}'),
        );
      },
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults({required this.results});

  final List<PetComTutor> results;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 56, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Nenhum resultado encontrado.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 80),
      itemCount: results.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) =>
          _PetResultCard(item: results[index]),
    );
  }
}

class _PetResultCard extends StatelessWidget {
  const _PetResultCard({required this.item});

  final PetComTutor item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final especieIcon = item.pet.especie == 'gato' ? '🐈' : '🐕';
    final detalhes = [
      if (item.pet.raca != null) item.pet.raca!,
      if (item.pet.peso != null) '${item.pet.peso!.toStringAsFixed(1)} kg',
    ].join(' · ');

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorScheme.secondaryContainer,
          child: Text(especieIcon, style: const TextStyle(fontSize: 20)),
        ),
        title: Row(
          children: [
            Text(
              item.pet.nome,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.arrow_forward, size: 12, color: Colors.grey),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                item.tutor.nome,
                style: TextStyle(
                  fontSize: 13,
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        subtitle: detalhes.isNotEmpty ? Text(detalhes) : null,
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/pets/${item.pet.id}/prontuario'),
      ),
    );
  }
}
