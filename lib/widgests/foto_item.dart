import 'dart:io';
import 'package:flutter/material.dart';
import '../models/fotos.dart';

class FotoItem extends StatelessWidget {
  final Foto foto;

  const FotoItem({super.key, required this.foto});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.file(
        File(foto.path),
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
      title: Text(foto.name),
      subtitle: Text(foto.description),
    );
}
}