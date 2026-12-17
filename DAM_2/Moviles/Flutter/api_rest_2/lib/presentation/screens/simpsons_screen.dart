import 'package:api_rest_2/presentation/screens/simpsons_detail_screen.dart';
import 'package:api_rest_2/providers/simpsons_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SimpsonsScreen extends StatefulWidget {
  const SimpsonsScreen({super.key});

  @override
  State<SimpsonsScreen> createState() => _SimpsonsScreenState();
}

class _SimpsonsScreenState extends State<SimpsonsScreen> {
  final scrollController = ScrollController();
  int pagina = 1;
  bool isLoading = false;

  static const Color simpsonYellow = Color(0xFFFED90F);
  static const Color simpsonSkyBlue = Color(0xFF70D1FE);
  static const Color simpsonBrown = Color(0xFF42210B);

  @override
  void initState() {
    super.initState();
    final simpsonsProvider =
        Provider.of<SimpsonsProvider>(context, listen: false);
    simpsonsProvider.obtenerPersonajes(pagina);

    scrollController.addListener(() async {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200 &&
          !isLoading) {
        setState(() {
          isLoading = true;
        });
        pagina++;
        await simpsonsProvider.obtenerPersonajes(pagina);
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final simpsonsProvider = Provider.of<SimpsonsProvider>(context);

    return Scaffold(
      backgroundColor: simpsonYellow,
      appBar: AppBar(
        backgroundColor: simpsonSkyBlue,
        foregroundColor: simpsonBrown,
        elevation: 4,
        title: const Text(
          'Los Simpson',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 1.1,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        child: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: simpsonsProvider.personajes.isNotEmpty
              ? ListaPersonajesSimpsons(
                  controller: scrollController,
                  isLoading: isLoading,
                  simpsonsProvider: simpsonsProvider,
                )
              : const Center(
                  child: CircularProgressIndicator(
                    color: simpsonBrown,
                  ),
                ),
        ),
      ),
    );
  }
}

class ListaPersonajesSimpsons extends StatelessWidget {
  const ListaPersonajesSimpsons({
    super.key,
    required this.controller,
    required this.simpsonsProvider,
    required this.isLoading,
  });

  final SimpsonsProvider simpsonsProvider;
  final ScrollController controller;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.87,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: isLoading
          ? simpsonsProvider.personajes.length + 2
          : simpsonsProvider.personajes.length,
      controller: controller,
      itemBuilder: (context, index) {
        if (index < simpsonsProvider.personajes.length) {
          final personaje = simpsonsProvider.personajes[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SimpsonDetailScreen(personaje: personaje),
                ),
              );
            },
            child: Card(
              color: const Color(0xFFFFF8D6),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(
                  color: Colors.black87,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Hero(
                        tag: 'simpson_${personaje.id}',
                        child: FadeInImage(
                          placeholder: const AssetImage('assets/rosquilla.gif'),
                          image: NetworkImage(
                               "https://cdn.thesimpsonsapi.com/500${personaje.portraitPath}"),
                          imageErrorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image, size: 50);
                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        vertical: 8.0, horizontal: 6.0),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFED90F),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                      border: Border(
                        top: BorderSide(color: Colors.black87, width: 1.5),
                      ),
                    ),
                    child: Text(
                      personaje.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(
              color: Color(0xFF42210B),
            ),
          );
        }
      },
    );
  }
}
