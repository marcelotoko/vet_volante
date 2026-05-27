import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/database/app_database.dart';
import '../../../data/repositories/cliente_repository.dart';
import '../../../data/repositories/pet_repository.dart';
import '../../pets/viewmodels/pets_view_model.dart';

class ClienteDetalheScreen extends StatelessWidget {
  const ClienteDetalheScreen({required this.clienteId, super.key});

  final int clienteId;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => PetsViewModel(ctx.read<IPetRepository>(), clienteId),
      child: _ClienteDetalheView(clienteId: clienteId),
    );
  }
}

class _ClienteDetalheView extends StatefulWidget {
  const _ClienteDetalheView({required this.clienteId});

  final int clienteId;

  @override
  State<_ClienteDetalheView> createState() => _ClienteDetalheViewState();
}

class _ClienteDetalheViewState extends State<_ClienteDetalheView> {
  ClientesTableData? _cliente;

  @override
  void initState() {
    super.initState();
    _loadCliente();
  }

  Future<void> _loadCliente() async {
    final repo = context.read<IClienteRepository>();
    final todos = await repo.watchAll().first;
    final cliente = todos.where((c) => c.id == widget.clienteId).firstOrNull;
    if (mounted) setState(() => _cliente = cliente);
  }

  @override
  Widget build(BuildContext context) {
    final cliente = _cliente;

    return Scaffold(
      appBar: AppBar(
        title: Text(cliente?.nome ?? 'Cliente'),
        actions: [
          if (cliente != null)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Editar cliente',
              onPressed: () => context
                  .push('/clientes/${widget.clienteId}/editar')
                  .then((_) => _loadCliente()),
            ),
        ],
      ),
      body: Column(
        children: [
          if (cliente != null) _ClienteInfoCard(cliente: cliente),
          const Divider(height: 1),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                Icon(Icons.pets, size: 18),
                SizedBox(width: 8),
                Text(
                  'Pets',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
          const Expanded(child: _PetsList()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            context.push('/clientes/${widget.clienteId}/pets/novo'),
        icon: const Icon(Icons.add),
        label: const Text('Novo Pet'),
      ),
    );
  }
}

class _ClienteInfoCard extends StatelessWidget {
  const _ClienteInfoCard({required this.cliente});

  final ClientesTableData cliente;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      color: colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: colorScheme.primaryContainer,
            child: Text(
              cliente.nome[0].toUpperCase(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cliente.nome,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                _InfoRow(icon: Icons.phone_outlined, label: cliente.telefone),
                _InfoRow(icon: Icons.location_on_outlined, label: cliente.bairro),
                if (cliente.endereco != null)
                  _InfoRow(
                    icon: Icons.home_outlined,
                    label: cliente.endereco!,
                  ),
                if (cliente.observacoes != null)
                  _InfoRow(
                    icon: Icons.notes_outlined,
                    label: cliente.observacoes!,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.grey),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _PetsList extends StatelessWidget {
  const _PetsList();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PetsViewModel>();
    final pets = vm.pets;

    if (pets.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.pets, size: 56, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Nenhum pet cadastrado.\nToque em "Novo Pet" para adicionar.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      itemCount: pets.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) =>
          _PetCard(pet: pets[index], vm: vm),
    );
  }
}

class _PetCard extends StatelessWidget {
  const _PetCard({required this.pet, required this.vm});

  final PetsTableData pet;
  final PetsViewModel vm;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final especieIcon = pet.especie == 'gato' ? '🐈' : '🐕';
    final sexoLabel = switch (pet.sexo) {
      'M' => '♂ Macho',
      'F' => '♀ Fêmea',
      _ => null,
    };

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/pets/${pet.id}/prontuario'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: colorScheme.secondaryContainer,
                child: Text(especieIcon, style: const TextStyle(fontSize: 22)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          pet.nome,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        if (pet.castrado) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.tertiaryContainer,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Castrado',
                              style: TextStyle(
                                fontSize: 10,
                                color: colorScheme.onTertiaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (pet.raca != null)
                          _Tag(pet.raca!),
                        if (pet.peso != null)
                          _Tag('${pet.peso!.toStringAsFixed(1)} kg'),
                        if (sexoLabel != null)
                          _Tag(sexoLabel),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    tooltip: 'Editar pet',
                    onPressed: () => context.push(
                      '/clientes/${vm.clienteId}/pets/${pet.id}/editar',
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context)
          .textTheme
          .bodySmall
          ?.copyWith(color: Colors.grey[600]),
    );
  }
}
