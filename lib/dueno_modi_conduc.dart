import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class Usuario {
  final String id; // Agrega el campo ID
  final String username;
  final String password;

  Usuario({
    required this.id, // Actualiza el constructor para incluir el ID
    required this.username,
    required this.password,
  });
}

class ModificarConductorScreen extends StatelessWidget {
  const ModificarConductorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modificar datos del conductor'),
      ),
      body: FutureBuilder<List<Usuario>>(
        future: _fetchConductores(), // Obtener la lista de conductores
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ListTile(
                    title: Text(
                      '${snapshot.data![index].username}',
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        _mostrarModificarUsuario(
                            context, snapshot.data![index]);
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: const Color.fromARGB(
                            255, 124, 8, 8), // Color del botón
                      ),
                      child: Text('Modificar usuario'),
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(child: Text('No se encontraron conductores.'));
          }
        },
      ),
    );
  }

  Future<List<Usuario>> _fetchConductores() async {
    final response = await http.get(
      Uri.parse(
          "https://ear-piercing-instan.000webhostapp.com/getdata_choferes.php"),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) {
        return Usuario(
          id: json['id'], // Agrega el ID
          username: json['username'],
          password: json['password'],
        );
      }).toList();
    } else {
      throw Exception('Error al cargar los conductores');
    }
  }

  void _mostrarModificarUsuario(BuildContext context, Usuario usuario) {
    TextEditingController usernameController =
        TextEditingController(text: usuario.username);
    TextEditingController passwordController =
        TextEditingController(text: usuario.password);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Modificar usuario'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextFormField(
                controller: usernameController,
                decoration: InputDecoration(labelText: 'Nombre de usuario'),
              ),
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(labelText: 'Contraseña'),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancelar',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              style: TextButton.styleFrom(
                backgroundColor:
                    const Color.fromARGB(255, 124, 8, 8), // Color del botón
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                await _actualizarUsuario(usuario.id, usernameController.text,
                    passwordController.text);
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor:
                    const Color.fromARGB(255, 124, 8, 8), // Color del botón
              ),
              child: Text('Actualizar usuario'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _actualizarUsuario(
      String id, String nuevoUsername, String nuevaPassword) async {
    final response = await http.post(
      Uri.parse(
          "https://ear-piercing-instan.000webhostapp.com/editdata_choferes.php"),
      body: {
        'id': id,
        'username': nuevoUsername,
        'password': nuevaPassword,
      },
    );

    if (response.statusCode == 200) {
      print('Usuario actualizado en la base de datos:');
      print('ID: $id');
      print('Nuevo username: $nuevoUsername');
      print('Nueva contraseña: $nuevaPassword');
    } else {
      throw Exception('Error al actualizar el usuario en la base de datos');
    }
  }
}
