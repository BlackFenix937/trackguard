import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgregarConductorScreen extends StatelessWidget {
  AgregarConductorScreen({Key? key}) : super(key: key);

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> sendToServer(
      String username, String password, BuildContext context) async {
    final url = Uri.parse(
        "https://ear-piercing-instan.000webhostapp.com/adddata_usuarios.php");
    final response = await http.post(url, body: {
      'username': username,
      'password': password,
      'nivel': 'chofer', // Siempre será chofer
    });

    if (response.statusCode == 200) {
      print('Datos insertados correctamente');
      usernameController.clear();
      passwordController.clear();
      _showSuccessMessage(context);
    } else {
      print('Error al insertar datos: ${response.body}');
    }
  }

  void _showSuccessMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Usuario Registrado exitosamente'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agregar nuevo conductor'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Icon(
                Icons.person,
                size: 45,
                color: Colors.black,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: usernameController,
                decoration:
                    const InputDecoration(labelText: 'Nombre de usuario'),
              ),
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Apellidos'),
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Correo electrónico'),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Sexo'),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Unidad'),
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Número de teléfono'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  String username = usernameController.text;
                  String password = passwordController.text;
                  await sendToServer(username, password, context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                ),
                child: const Text(
                  'Registrar',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
