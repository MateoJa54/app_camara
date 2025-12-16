import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/foto_provider.dart';
import '../models/fotos.dart';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class FotoController {
  final FotoProvider provider;
  final ImagePicker picker = ImagePicker();

  // Constructor
  FotoController({required this.provider});

  // metodo para tomar la foto 
  Future<void> tomarFoto(BuildContext context) async {
  final XFile? foto = await picker.pickImage(source: ImageSource.camera);

  if (foto == null) return;

  final dir = await getApplicationDocumentsDirectory();
  final ext = p.extension(foto.path);
  final fileName = 'foto_${DateTime.now().millisecondsSinceEpoch}$ext';
  final savedPath = p.join(dir.path, fileName);

  await File(foto.path).copy(savedPath);

  provider.agregarFoto(
    Foto(
      path: savedPath,
      name: "Foto ${provider.fotos.length + 1}",
      description: 'Foto tomada con la cámara',
    ),
  );

  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Foto tomada y guardada exitosamente'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 3),
      ),
    );
  }
}

}