import 'dart:typed_data';
import 'package:flutter/material.dart';

class DecodifyScreen extends StatelessWidget {
  final Uint8List imageData;

  const DecodifyScreen({Key? key, required this.imageData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Imagen desde Base de Datos'),
      ),
      body: Center(
        child: Image.memory(
          imageData,
          errorBuilder: (context, error, stackTrace) {
            return Text('No se pudo cargar la imagen');
          },
        ),
      ),
    );
  }
}
