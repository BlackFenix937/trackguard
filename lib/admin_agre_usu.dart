import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgregarUsuarioScreen extends StatelessWidget {
  final Future<void> Function(String username, String password, String nivel)
      addExpense; // Función para agregar gasto

  const AgregarUsuarioScreen({required this.addExpense, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextEditingController usernameController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController nivelController = TextEditingController();

    // Función para enviar datos al servidor PHP
    Future<void> sendToServer(
        String username, String password, String nivel) async {
      final url = Uri.parse(
          "https://ear-piercing-instan.000webhostapp.com/adddata_usuarios.php");
      final response = await http.post(url, body: {
        'username': username,
        'password': password,
        'nivel': nivel,
      });

      if (response.statusCode == 200) {
        // Datos enviados correctamente
        print('Datos insertados correctamente');
      } else {
        // Error al enviar datos
        print('Error al insertar datos: ${response.body}');
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Usuario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            TextFormField(
              controller: usernameController,
              decoration: const InputDecoration(labelText: 'Usuario'),
            ),
            TextFormField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Contraseña'),
            ),
            TextFormField(
              controller: nivelController,
              decoration: const InputDecoration(labelText: 'Nivel'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // Obtener los valores de los campos de texto
                String username = usernameController.text;
                String password = passwordController.text;
                String nivel = nivelController.text;

                // Llamar a la función para enviar datos al servidor
                await sendToServer(username, password, nivel);

                // Llamar a la función para agregar el gasto
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Guardar',
                style: TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
