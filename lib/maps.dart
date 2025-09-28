import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Visualizar extends StatelessWidget {
  const Visualizar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visualizar unidad'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                launchMapURL(context, 'https://maps.app.goo.gl/????');
              },
              child: const Text(
                'Mostrar ubicación 1 en el mapa',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                launchMapURL(context, 'https://maps.app.goo.gl/?????');
              },
              child: const Text(
                'Mostrar ubicación 2 en el mapa',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                launchMapURL(context, 'https://maps.app.goo.gl/????');
              },
              child: const Text(
                'Mostrar ubicación 3 en el mapa',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void launchMapURL(BuildContext context, String mapUrl) async {
    if (await canLaunch(mapUrl)) {
      await launch(mapUrl);
    } else {
      // Si no se puede abrir el enlace, muestra un mensaje de error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'No se pudo abrir el enlace en Google Maps.',
          ),
        ),
      );
    }
  }
}
