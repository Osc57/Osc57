import 'package:flutter/material.dart';

class MarcadorProvider extends ChangeNotifier {
  int _puntosLocal = 0;
  int _puntosVisitante = 0;
  int _indiceTab = 0;

  int get puntosLocal => _puntosLocal;
  int get puntosVisitante => _puntosVisitante;
  int get indiceTab => _indiceTab;

  void sumarLocal(int puntos) {
    _puntosLocal += puntos;
    notifyListeners();
  }

  void sumarVisitante(int puntos) {
    _puntosVisitante += puntos;
    notifyListeners();
  }

  void reiniciarMarcador() {
    _puntosLocal = 0;
    _puntosVisitante = 0;
    notifyListeners();
  }

  void cambiarTab(int nuevoIndice) {
    _indiceTab = nuevoIndice;
    notifyListeners();
  }

   void modificarVisitante(int cantidad) {
    if (_puntosVisitante + cantidad >= 0) {
      _puntosVisitante += cantidad;
      notifyListeners();
    }
  }

  void modificarLocal(int cantidad) {
    if (_puntosLocal + cantidad >= 0) {
      _puntosLocal += cantidad;
      notifyListeners();
    }
  }
}
