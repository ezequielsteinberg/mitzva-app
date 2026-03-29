import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/domain/entities/jabruta.dart';
import 'package:template/domain/entities/mitzva_data.dart';
import 'package:template/presentation/flows/mesa/providers/mesa_provider.dart';
import 'package:easy_localization/easy_localization.dart';

class MesaScreen extends HookConsumerWidget {
  const MesaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(mesaProvider);
    final provider = ref.read(mesaProvider.notifier);

    final lugarController = useTextEditingController(text: state.mitzvaData.lugar);
    final notasController = useTextEditingController(text: state.mitzvaData.notas);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Mesa de Mivtzoim',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeaderInfo(lugarController, provider),
              const SizedBox(height: 24),
              _buildCountersSection(state.mitzvaData, provider),
              const SizedBox(height: 32),
              _buildJabrutaSection(context, state.mitzvaData.jabrutot, provider),
              const SizedBox(height: 32),
              _buildNotesSection(notasController, provider),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderInfo(TextEditingController controller, MesaProvider provider) {
    final now = DateTime.now();
    final fecha = DateFormat('EEEE d, MMMM yyyy').format(now);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(fecha.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            onChanged: provider.updateLugar,
            decoration: const InputDecoration(
              hintText: 'Ubicación / Lugar de la mesa',
              border: InputBorder.none,
              icon: Icon(Icons.location_on, color: Colors.blueAccent),
            ),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildCountersSection(MitzvaData data, MesaProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contadores',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            _buildCounterCard(
              title: 'Tefilín',
              value: data.tefilin.toString(),
              icon: Icons.accessibility_new_rounded,
              color: Colors.deepOrange,
              onTap: () => provider.updateCounter(addTefilin: true),
            ),
            _buildCounterCard(
              title: 'Velas',
              value: data.velas.toString(),
              icon: Icons.wb_twilight_rounded,
              color: Colors.amber,
              onTap: () => provider.updateCounter(addVela: true),
            ),
            _buildCounterCard(
              title: 'Tzedaká',
              value: '\$${data.tzedaka.toInt()}',
              icon: Icons.monetization_on_rounded,
              color: Colors.green,
              onTap: () => provider.updateCounter(addTzedaka: 10.0), // Hardcoded 10 for quick action
            ),
            _buildCounterCard(
              title: 'Mitzvot',
              value: data.mitzvotDelDia.toString(),
              icon: Icons.star_rounded,
              color: Colors.blue,
              onTap: () => provider.updateCounter(addMitzva: true),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCounterCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3), width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const Spacer(),
              Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: color)),
              Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color.withOpacity(0.8))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJabrutaSection(BuildContext context, List<Jabruta> jabrutot, MesaProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Jabrutá',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle, color: Colors.blueAccent, size: 28),
              onPressed: () => _showAddJabrutaModal(context, provider),
            )
          ],
        ),
        const SizedBox(height: 8),
        if (jabrutot.isEmpty)
          const Text('Aún no sumaste ninguna jabrutá hoy.', style: TextStyle(color: Colors.grey))
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: jabrutot.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final val = jabrutot[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(backgroundColor: Colors.blueAccent, child: Icon(Icons.person, color: Colors.white)),
                title: Text(val.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('Madre: ${val.motherName}'),
              );
            },
          ),
      ],
    );
  }

  Widget _buildNotesSection(TextEditingController notasController, MesaProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Notas y Resumen Diario',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            controller: notasController,
            onChanged: provider.updateNotas,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Anota contactos, detalles o el motivo del día...',
              border: InputBorder.none,
            ),
          ),
        )
      ],
    );
  }

  void _showAddJabrutaModal(BuildContext context, MesaProvider provider) {
    String name = '';
    String mother = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Nueva Jabrutá', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextField(
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Nombre'),
                onChanged: (val) => name = val,
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: const InputDecoration(labelText: 'Nombre de la madre'),
                onChanged: (val) => mother = val,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  provider.addJabruta(name, mother);
                  Navigator.pop(ctx);
                },
                child: const Text('Guardar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
