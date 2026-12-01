import 'package:api_rest_2/providers/rickmorty_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rickMortyProvider = RickMortyProvider();

    return Scaffold(
      appBar: AppBar(title: const Text('Rick & Morty'), centerTitle: true),
      body: FutureBuilder(
        future: rickMortyProvider.obtenerPersonajes(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Se ha producido un error'));
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else {
            final _personajes = rickMortyProvider.personajes;
            return Center(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: _personajes.length,
                itemBuilder: (context, index) {
                  final personaje = _personajes[index];

                  return GestureDetector(
                    onTap: () { 
                      context.go('/detalle', extra: personaje);
                    },

                    child: Card(
                      child: Column(
                        children: [
                          Expanded(child: Image.network(personaje.image)),
                          Text(
                            personaje.name,
                            style: const TextStyle(
                              fontSize: 16,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
