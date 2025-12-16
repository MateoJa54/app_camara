import 'package:flutter/material.dart';

import '../models/fotos.dart';

class FotoProvider with ChangeNotifier {
  List<Foto> _fotos = [];
  List<Foto> get fotos => _fotos;

  void agregarFoto(Foto foto) {
    _fotos.add(foto);
    notifyListeners();
  }
}