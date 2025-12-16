import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/foto_controller.dart';
import '../providers/foto_provider.dart';
import '../widgests/foto_item.dart';

class FotoView extends StatelessWidget {
  const FotoView({super.key});

  @override
  Widget build(BuildContext context) {
    final fotoProvider = Provider.of<FotoProvider>(context);
    final fotoController = FotoController(provider: fotoProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Mis fotografias'),
      ),
      body: ListView.builder(
        itemCount: fotoProvider.fotos.length,
        itemBuilder: (context, index) {
          final foto = fotoProvider.fotos[index];
          return FotoItem(foto: foto);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => fotoController.tomarFoto(context),
        child: Icon(Icons.camera_alt),
      ),
    );
  }
}