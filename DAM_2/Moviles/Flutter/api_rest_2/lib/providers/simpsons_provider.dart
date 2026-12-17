import 'package:api_rest_2/model/simpson/episodios_simpsons.dart';
import 'package:api_rest_2/model/simpson/simpson_model.dart'; // Ajusta a tu ruta
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SimpsonsProvider extends ChangeNotifier {
  final url = 'thesimpsonsapi.com';
  List<Result> personajes = [];
  List<EpisodioResult> episodios = [];
  int totalPaginas = 60;

  //////////////////////////////////////////////////////////////////
  /// Obtenemos los personajes del provider
  /// pasándole el número de página
  //////////////////////////////////////////////////////////////////

  Future<void> obtenerPersonajes(int pagina) async {
    if (pagina > totalPaginas) return;
    try {
      final result = await http.get(
        Uri.https(url, "/api/characters", {'page': pagina.toString()}),
      );
      final response = simpsonsFromJson(result.body);
      totalPaginas = response.pages;
      // Añado los 20 personajes a la lista
      personajes.addAll(response.results);
    } catch (e) {
      rethrow; // La pantalla se entera y no avanza de página
    }

    notifyListeners();
  }

  //////////////////////////////////////////////////////////////////
  /// Obtenemos los episodios de Los Simpson
  //////////////////////////////////////////////////////////////////

  Future<List<EpisodioResult>> obtenerEpisodio(Result personaje) async {
    episodios = [];

    try {
      final result = await http.get(
        Uri.https(url, "/api/episodes", {'page': '1'}),
      );
      final response = episodiosSimpsonsFromJson(result.body);
      episodios.addAll(response.results);
      notifyListeners();
    } catch (e) {
      rethrow;
    }

    return episodios;
  }
}
