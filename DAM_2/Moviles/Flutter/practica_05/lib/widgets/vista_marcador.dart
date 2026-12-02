import 'package:flutter/material.dart';
import 'package:practica_05/provider/marcador_provider.dart';
import 'package:provider/provider.dart';


class VistaMarcador extends StatelessWidget {
  const VistaMarcador({super.key});

  @override
  Widget build(BuildContext context) {
    final marcador = context.watch<MarcadorProvider>();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Columna Local
              _EquipoColumna(
                nombre: 'LOCAL',
                puntos: marcador.puntosLocal,
                onSumar: (pts) => context.read<MarcadorProvider>().sumarLocal(pts),
              ),
              const SizedBox(height: 250, child: VerticalDivider(thickness: 2)),
              // Columna Visitante
              _EquipoColumna(
                nombre: 'VISITANTE',
                puntos: marcador.puntosVisitante,
                onSumar: (pts) => context.read<MarcadorProvider>().sumarVisitante(pts),
              ),
            ],
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () => context.read<MarcadorProvider>().reiniciarMarcador(),
            icon: const Icon(Icons.refresh),
            label: const Text('REINICIAR'),
          ),
        ],
      ),
    );
  }
}

class _EquipoColumna extends StatelessWidget {
  final String nombre;
  final int puntos;
  final Function(int) onSumar;

  const _EquipoColumna({
    required this.nombre,
    required this.puntos,
    required this.onSumar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(nombre, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text('$puntos', style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w900)),
        const SizedBox(height: 16),
        ElevatedButton(onPressed: () => onSumar(1), child: const Text('+1 PUNTO')),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: () => onSumar(2), child: const Text('+2 PUNTOS')),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: () => onSumar(3), child: const Text('+3 PUNTOS')),
      ],
    );
  }
}
