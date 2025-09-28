import 'package:flutter/material.dart';
import 'package:trackguard/chof_agre_gast.dart';
import 'package:trackguard/dueno_agre_conduc.dart';
import 'package:trackguard/dueno_agre_gast.dart';
import 'package:trackguard/dueno_modi_conduc.dart';
import 'package:trackguard/dueno_vis_gast.dart';
import 'package:http/http.dart' as http;
import 'package:trackguard/maps.dart';
import 'package:trackguard/chof_agre_gast.dart';

class Due_Scr extends StatelessWidget {
  const Due_Scr({Key? key}) : super(key: key);

  Future<void> addExpenive(String motivo, String monto, String fecha,
      int unidad, String? imageName) async {
    // Envía la solicitud HTTP para agregar un nuevo gasto
    final response = await http.post(
      Uri.parse(
          "https://ear-piercing-instan.000webhostapp.com/adddata_gastos.php"),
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
              // Cerrar sesión y navegar de regreso a la pantalla de inicio de sesión
              Navigator.pushReplacementNamed(context, '/LoginPage');
            },
            child: Text(
              'Cerrar sesión',
              style: TextStyle(
                color: Color.fromARGB(
                    255, 124, 8, 8), // Cambia el color del texto del botón aquí
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icono de usuario
            const Icon(
              Icons.person, // Icono de usuario
              size: 50, // Tamaño del icono
              color: Color.fromARGB(255, 0, 0, 0), // Color del icono
            ),
            const SizedBox(height: 16), // Espacio entre el icono y los textos
            // Textos
            const Text(
              'Dueño de la unidad',
              style: TextStyle(fontSize: 18),
            ),
            const Text(
              'Opciones',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(
                height: 16), // Espacio entre los textos y los botones
            // Botones
            ElevatedButton.icon(
              onPressed: () {
                // Navegar a la pantalla para agregar un nuevo conductor
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AgregarConductorScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.person), // Icono del botón
              label: const Text('Agregar nuevo conductor'), // Texto del botón
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(
                    255, 124, 8, 8), // Cambia el color del botón
                fixedSize: const Size(400, 50),
              ),
            ),
            const SizedBox(height: 16), // Espacio entre botones
            ElevatedButton.icon(
              onPressed: () {
                // Navegar a la pantalla para modificar datos del conductor
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ModificarConductorScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.edit), // Icono del botón
              label: const Text(
                  'Modificar datos del conductor'), // Texto del botón
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(
                    255, 124, 8, 8), // Cambia el color del botón
                fixedSize: const Size(400, 50),
              ),
            ),
            const SizedBox(height: 16), // Espacio entre botones
            ElevatedButton.icon(
              onPressed: () {
                // Navegar a la pantalla para visualizar gastos
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListaGastosScreen(
                      unidad: '',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.money), // Icono del botón
              label: const Text('Visualizar gastos'), // Texto del botón
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(
                    255, 124, 8, 8), // Cambia el color del botón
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
            const SizedBox(height: 16), // Espacio entre botones
            ElevatedButton.icon(
              onPressed: () {
                // Navega a la pantalla para agregar un nuevo gasto
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        GastoScreen(addExpensive: addExpenive),
                  ),
                );
              },
              icon: const Icon(Icons.money_off_sharp),
              label: const Text('Agregar nuevo gasto'),
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                fixedSize: const Size(400, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VisualizarUnidadesScreen {
  VisualizarUnidadesScreen();
  // Aquí puedes definir la pantalla Visualizar Unidades si es necesario
}
