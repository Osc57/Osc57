import 'package:flutter/material.dart';
import 'package:practica_05/provider/marcador_provider.dart';
import 'package:provider/provider.dart';


class VistaResultado extends StatelessWidget {
  const VistaResultado({super.key});

  @override
  Widget build(BuildContext context) {
    final marcador = context.watch<MarcadorProvider>();
    
    String mensajeGanador;
    if (marcador.puntosLocal > marcador.puntosVisitante) {
      mensajeGanador = '¡Gana el equipo LOCAL!';
    } else if (marcador.puntosVisitante > marcador.puntosLocal) {
      mensajeGanador = '¡Gana el equipo VISITANTE!';
    } else {
      mensajeGanador = '¡EMPATE!';
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'RESULTADO FINAL',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Text(
            '${marcador.puntosLocal}  -  ${marcador.puntosVisitante}',
            style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 24),
          Text(
            mensajeGanador,
            style: const TextStyle(fontSize: 24, color: Colors.orange, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
