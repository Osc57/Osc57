import 'package:flutter/material.dart';
import 'package:practica_05/provider/marcador_provider.dart';
import 'package:provider/provider.dart';

import 'resultado_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final marcador = context.watch<MarcadorProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Basketball Score'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // ================= SECCIÓN LOCAL =================
            Column(
              children: [
                const Text(
                  'Local',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _FilaControlesPuntos(
                  puntos: marcador.puntosLocal,
                  onModificar: (val) =>
                      context.read<MarcadorProvider>().modificarLocal(val),
                ),
              ],
            ),

            // ================= SECCIÓN CENTRAL =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () =>
                      context.read<MarcadorProvider>().reiniciarMarcador(),
                  child: const Icon(Icons.refresh),
                ),

                Image.asset(
                  'assets/img/basketball.png',
                  width: 95,
                  height: 95,
                  fit: BoxFit.contain,
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ResultadoScreen(),
                      ),
                    );
                  },
                  child: const Icon(Icons.arrow_forward),
                ),
              ],
            ),

            // ================= SECCIÓN VISITANTE =================
            Column(
              children: [
                _FilaControlesPuntos(
                  puntos: marcador.puntosVisitante,
                  onModificar: (val) =>
                      context.read<MarcadorProvider>().modificarVisitante(val),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Visitante',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilaControlesPuntos extends StatelessWidget {
  final int puntos;
  final Function(int) onModificar;

  const _FilaControlesPuntos({required this.puntos, required this.onModificar});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Izquierda: botón -1 por defecto
        ElevatedButton(
          onPressed: () => onModificar(-1),
          child: const Text('-1', style: TextStyle(fontSize: 20)),
        ),

        // Centro: puntaje
        Text('$puntos', style: const TextStyle(fontSize: 120)),

        // Derecha: +1 arriba y +2 abajo por defecto
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => onModificar(1),
              child: const Text('+1', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => onModificar(2),
              child: const Text('+2', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ],
    );
  }
}
