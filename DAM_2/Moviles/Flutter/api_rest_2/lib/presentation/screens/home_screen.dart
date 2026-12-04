import 'package:api_rest_2/providers/rickmorty_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
   
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final scrollController = ScrollController(); // Este controlador me servirá para saber cuando llego abajo
  int pagina = 1;
  bool isLoading = false; 

  @override
  void initState() {
    super.initState();
    final rickAndMortyProvider = Provider.of<RickMortyProvider>(context, listen: false);
    rickAndMortyProvider.obtenerPersonajes(pagina);
    scrollController.addListener(() async {
      // Añadimos && !isLoading para que no haga varias peticiones a la vez mientras carga
      if ( scrollController.position.pixels == scrollController.position.maxScrollExtent && !isLoading ){
        setState(() {
          isLoading = true;
        });
        pagina++;
        await rickAndMortyProvider.obtenerPersonajes( pagina );
        if (mounted) { // Añadido para evitar errores si sales de la pantalla mientras carga
          setState(() {
            isLoading = false;
          });
        }
      }
    },);

  }

  // Añadido para liberar el controlador cuando se cierra la pantalla
  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final rickAndMortyProvider = Provider.of<RickMortyProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Rick & Morty'),
        centerTitle: true,),
        body: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: rickAndMortyProvider.personajes.isNotEmpty 
                ? ListaPersonajes(
                  controller: scrollController,
                  isLoading: isLoading,
                  rickmortyProvider: rickAndMortyProvider,
                )
                : Center(child: CircularProgressIndicator.adaptive(),)
        )
        
    );
  }
}

class ListaPersonajes extends StatelessWidget {
  const ListaPersonajes({ // Cambiado 'new' por 'ListaPersonajes'
    super.key,
    required this.controller, // Quitamos el '_' porque Dart no permite parámetros nombrados privados
    required this.rickmortyProvider,
    required this.isLoading
  });

  final RickMortyProvider rickmortyProvider;
  final ScrollController controller;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            ), 
          itemCount: isLoading 
            ? rickmortyProvider.personajes.length + 2
            : rickmortyProvider.personajes.length,
          controller: controller,
          itemBuilder: (context, index) {

            if ( index < rickmortyProvider.personajes.length ) {
              final personaje = rickmortyProvider.personajes[index];
              return GestureDetector(
                onTap: () {
                  context.go('/detalle', extra: personaje); // Añadida la '/' inicial (si tu ruta la usa)
                },
                child: Card(
                  child: Column(
                    children: [
                      Expanded(
                            child: FadeInImage(
                                placeholder: AssetImage('assets/portal.gif'), 
                                image: NetworkImage(personaje.image!),
                            ),
                          ),
                      Text( personaje.name!, style: TextStyle(fontSize: 16, overflow: TextOverflow.ellipsis),), // Añadido 'TextOverflow'
                    ],
                  )
                ),
              );
            } else {
              return Center( child: CircularProgressIndicator.adaptive(),);
            }
            
          },
        );
  }
}
