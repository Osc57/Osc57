import 'package:flutter/material.dart';
import 'package:practica_05/provider/marcador_provider.dart';
import 'package:provider/provider.dart';

class ResultadoScreen extends StatelessWidget {
  const ResultadoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final marcador = context.watch<MarcadorProvider>();

    String resultadoTexto;
    if (marcador.puntosLocal > marcador.puntosVisitante) {
      resultadoTexto = 'Ganó el equipo local 😁';
    } else if (marcador.puntosVisitante > marcador.puntosLocal) {
      resultadoTexto = 'Ganó el equipo visitante 😶';
    } else {
      resultadoTexto = 'Fue un empate 🤨';
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Basketball Score'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          const Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(
                top: 20.0,
              ),
              child: Text(
                'Local - Visitante',
                style: TextStyle(fontSize: 32),
              ),
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize
                  .min,
              children: [
                Text(
                  '${marcador.puntosLocal} - ${marcador.puntosVisitante}',
                  style: const TextStyle(
                    fontSize: 90,
                 
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  resultadoTexto,
                  style: const TextStyle(
                    fontSize: 32,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
