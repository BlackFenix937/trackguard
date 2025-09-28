import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ListaGastosScreen extends StatelessWidget {
  const ListaGastosScreen({Key? key, required String unidad}) : super(key: key);

  Future<List<Map<String, dynamic>>> _fetchGastos(int unidad) async {
    final response = await http.post(
      Uri.parse(
          "https://ear-piercing-instan.000webhostapp.com/getdata_gastos.php"),
      body: {'unidad': unidad.toString()}, // Pasamos la unidad como entero
    );

    print("Respuesta del servidor: ${response.body}");

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception('Error al cargar los gastos');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de gastos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () async {
                try {
                  List<Map<String, dynamic>> gastos = await _fetchGastos(
                      1); // Pasamos el valor de la unidad como entero
                  if (gastos.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ListaGastosWidget(
                            unidad: 1,
                            gastos: gastos), // Pasamos la unidad como entero
                      ),
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Error'),
                        content: Text(
                          'No hay datos disponibles para la Unidad 1.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('OK'),
                          ),
                        ],
                      ),
                    );
                  }
                } catch (e) {
                  print("Error al cargar los gastos: $e");
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Error'),
                      content: Text(
                        'Hubo un error al cargar los gastos. Por favor, inténtalo de nuevo más tarde.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              icon: Icon(Icons.local_shipping),
              label: Text('Unidad 1'),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                try {
                  List<Map<String, dynamic>> gastos = await _fetchGastos(
                      2); // Pasamos el valor de la unidad como entero
                  if (gastos.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ListaGastosWidget(
                            unidad: 2,
                            gastos: gastos), // Pasamos la unidad como entero
                      ),
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Error'),
                        content: Text(
                          'No hay datos disponibles para la Unidad 2.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('OK'),
                          ),
                        ],
                      ),
                    );
                  }
                } catch (e) {
                  print("Error al cargar los gastos: $e");
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Error'),
                      content: Text(
                        'Hubo un error al cargar los gastos. Por favor, inténtalo de nuevo más tarde.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              icon: Icon(Icons.local_shipping),
              label: Text('Unidad 2'),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListaGastosWidget extends StatelessWidget {
  final int unidad;
  final List<Map<String, dynamic>> gastos;

  const ListaGastosWidget(
      {Key? key, required this.unidad, required this.gastos})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            'Lista de gastos de la Unidad $unidad'), // Usamos la unidad como entero
      ),
      body: gastos.isNotEmpty
          ? ListView.builder(
              itemCount: gastos.length,
              itemBuilder: (context, index) {
                String idGastos = gastos[index]['id_gastos'].toString();
                String imagenPath = gastos[index]['imagen'];
                return Card(
                  child: ListTile(
                    title: Text('Gasto ${index + 1}'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Monto: \$${gastos[index]['monto']}'),
                        Text('Motivo: ${gastos[index]['motivo']}'),
                        Text('Fecha: ${gastos[index]['fecha']}'),
                      ],
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        if (imagenPath != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DecodifyScreen(
                                imagenPath: imagenPath,
                              ),
                            ),
                          );
                        } else {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Error'),
                              content: Text(
                                'No se encontró imagen asociada a este gasto.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: Text('OK'),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      child: Text('Visualizar Imagen'),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                      ),
                    ),
                  ),
                );
              },
            )
          : Center(
              child: Text('No hay datos disponibles para la Unidad $unidad')),
    );
  }
}

class DecodifyScreen extends StatelessWidget {
  final String imagenPath;

  const DecodifyScreen({Key? key, required this.imagenPath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Visualizar Imagen'),
      ),
      body: Center(
        child: Image.network(
          'https://ear-piercing-instan.000webhostapp.com/$imagenPath',
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return CircularProgressIndicator();
          },
          errorBuilder: (context, error, stackTrace) =>
              Text('Error al cargar la imagen: $error'),
        ),
      ),
    );
  }
}
