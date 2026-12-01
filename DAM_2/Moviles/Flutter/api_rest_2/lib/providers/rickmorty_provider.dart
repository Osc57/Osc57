import 'package:api_rest_2/model/personaje.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RickMortyProvider extends ChangeNotifier {
  final url = 'rickandmortyapi.com';
  List<Personaje> personajes = [];

  RickMortyProvider() {
    obtenerPersonajes();
  }

  Future<void> obtenerPersonajes() async {
    final result = await http.get(Uri.https(url, "/api/character"));
    final response = personajeResponseFromJson(result.body);
    personajes = response.results; 
    notifyListeners();
  }
}
