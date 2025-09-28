import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:trackguard/admin_agre_usu.dart'; // Ajusta la ruta según tu estructura de paquetes

class AdminScr extends StatelessWidget {
  const AdminScr({Key? key}) : super(key: key);

  Future<void> addExpense(String motivo, String monto, String fecha) async {
    final response = await http.post(
      Uri.parse(
          "https://ear-piercing-instan.000webhostapp.com/adddata_usuarios.php"),
    );

    // Maneja la respuesta si es necesario
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/LoginPage');
            },
            child: Text(
              'Cerrar sesión',
              style: TextStyle(
                color: Color.fromARGB(255, 124, 8, 8),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.person,
              size: 50,
              color: Color.fromARGB(255, 0, 0, 0),
            ),
            const SizedBox(height: 16),
            const Text(
              'Administrador del Sistema',
              style: TextStyle(fontSize: 18),
            ),
            const Text(
              'Opciones',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AgregarUsuarioScreen(addExpense: addExpense),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Agregar nuevo usuario'),
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                fixedSize: const Size(400, 50),
              ),
            ),
            const SizedBox(height: 16), // Espacio entre botones
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Visualizar(),
                  ),
                );
              },
              icon: const Icon(Icons.directions_car), // Icono del botón
              label: const Text('Visualizar unidades'), // Texto del botón
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(
                    255, 124, 8, 8), // Cambia el color del botón
                fixedSize: const Size(400, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
                launchMapURL(context, 'https://maps.app.goo.gl/???');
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
                launchMapURL(context, 'https://maps.app.goo.gl/???');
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
