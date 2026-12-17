import 'package:api_rest_2/model/simpson/simpson_model.dart';
import 'package:api_rest_2/providers/simpsons_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SimpsonDetailScreen extends StatelessWidget {
  final Result personaje;

  const SimpsonDetailScreen({super.key, required this.personaje});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFFED90F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF70D1FE),
        foregroundColor: const Color(0xFF42210B),
        title: Text(personaje.name),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.35,
              width: double.infinity,
              child: Hero(
                tag: 'simpson_${personaje.id}',
                child: Image.network(
                   "https://cdn.thesimpsonsapi.com/500${personaje.portraitPath}",
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(10),
              height: size.height * 0.14,
              width: double.infinity,
              child: Row(
                children: [
                  cardData(
                    'Status',
                    personaje.status.toString() == "Status.ALIVE"
                        ? "ALIVE"
                        : "DEAD",
                  ),
                  cardData(
                    'Edad',
                    personaje.age != null ? personaje.age.toString() : 'N/A',
                  ),
                  cardData(
                    'Ocupación',
                    personaje.occupation,
                  ),
                ],
              ),
            ),
            const Text(
              'Episodios',
              style: TextStyle(fontSize: 17, color: Color(0xFF42210B)),
            ),
            ListaEpisodiosSimpson(size: size, personaje: personaje),
          ],
        ),
      ),
    );
  }

  Expanded cardData(String titulo, String caracteristica) {
    return Expanded(
      child: Card(
        color: const Color(0xFFFFF8D6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              titulo,
              style: const TextStyle(color: Color(0xFF42210B)),
            ),
            Text(
              caracteristica,
              style: const TextStyle(
                overflow: TextOverflow.ellipsis,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListaEpisodiosSimpson extends StatefulWidget {
  const ListaEpisodiosSimpson({
    super.key,
    required this.size,
    required this.personaje,
  });

  final Size size;
  final Result personaje;

  @override
  State<ListaEpisodiosSimpson> createState() => _ListaEpisodiosSimpsonState();
}

class _ListaEpisodiosSimpsonState extends State<ListaEpisodiosSimpson> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        Provider.of<SimpsonsProvider>(context, listen: false)
            .obtenerEpisodio(widget.personaje);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final simpsonsProvider = Provider.of<SimpsonsProvider>(context);
    return SizedBox(
      height: widget.size.height * 0.35,
      child: ListView.builder(
        itemCount: simpsonsProvider.episodios.length,
        itemBuilder: (context, index) {
          final episodio = simpsonsProvider.episodios[index];
          // Convertimos DateTime a String de forma segura sin usar "as String"
          final fecha = episodio.airdate != null
              ? "${episodio.airdate!.year}-${episodio.airdate!.month.toString().padLeft(2, '0')}-${episodio.airdate!.day.toString().padLeft(2, '0')}"
              : "";

          return ListTile(
            leading: Text(
              'S${episodio.season}E${episodio.episodeNumber}',
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
            title: Text(
              episodio.name,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              episodio.synopsis,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.black54),
            ),
            trailing: Text(
              fecha,
              style: const TextStyle(color: Colors.black87),
            ),
          );
        },
      ),
    );
  }
}
