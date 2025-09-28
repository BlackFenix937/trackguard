import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:trackguard/chof_agre_gast.dart'; // Importa la pantalla de agregar gasto

class Chof_scr extends StatelessWidget {
  const Chof_scr({Key? key}) : super(key: key);

  Future<void> addExpense(
      String motivo, String monto, String fecha, String? imageName) async {
    // Envía la solicitud HTTP para agregar un nuevo gasto
    final response = await http.post(
      Uri.parse(
          "https://ear-piercing-instan.000webhostapp.com/adddata_gastos.php"),
      body: {
        'motivo': motivo,
        'monto': monto,
        'fecha': fecha,
      },
    );

    // Maneja la respuesta si es necesario
    if (response.statusCode == 200) {
      // Gasto agregado exitosamente
      print('Gasto agregado correctamente');
    } else {
      // Error al agregar el gasto
      print('Error al agregar el gasto: ${response.body}');
    }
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
              'Chofer de la unidad',
              style: TextStyle(fontSize: 18),
            ),
            const Text(
              'Opciones',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // Navega a la pantalla para agregar un nuevo gasto
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AgregarGastoScreen(addExpense: addExpense),
                  ),
                );
              },
              icon: const Icon(Icons.add),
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
