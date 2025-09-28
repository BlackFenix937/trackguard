import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class GastoScreen extends StatefulWidget {
  final Future<void> Function(String motivo, String monto, String fecha,
      int unidad, String? imageName) addExpensive;

  const GastoScreen({required this.addExpensive, Key? key}) : super(key: key);

  @override
  _AgregarGastoScreenState createState() => _AgregarGastoScreenState();
}

class _AgregarGastoScreenState extends State<GastoScreen> {
  TextEditingController motivoController = TextEditingController();
  TextEditingController montoController = TextEditingController();
  TextEditingController fechaController = TextEditingController();
  File? selectedImage;
  int? selectedUnit;

  // Opciones de unidad
  List<int> unitOptions = [1, 2];

  Future<void> sendToServer(String motivo, String monto, String fecha,
      int? unidad, File? image) async {
    final url = Uri.parse(
        "https://ear-piercing-instan.000webhostapp.com/adddata_gastos.php");

    var request = http.MultipartRequest('POST', url);
    request.fields['motivo'] = motivo;
    request.fields['monto'] = monto;
    request.fields['fecha'] = fecha;
    if (unidad != null) {
      request.fields['unidad'] = unidad.toString();
    }

    if (image != null) {
      var stream = http.ByteStream(image.openRead());
      var length = await image.length();

      var multipartFile = http.MultipartFile('imagen', stream, length,
          filename: image.path.split('/').last);
      request.files.add(multipartFile);
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      print('Datos insertados correctamente');
      // Muestra el mensaje de éxito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gasto agregado correctamente'),
          duration: Duration(seconds: 2),
        ),
      );

      // Limpia los campos
      motivoController.clear();
      montoController.clear();
      fechaController.clear();
      setState(() {
        selectedImage = null;
        selectedUnit = null;
      });
    } else {
      print('Error al insertar datos: ${response.body}');
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> pickDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2010),
      lastDate: DateTime(2101),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: Color.fromARGB(
                  255, 134, 26, 26), // Cambia el color de los botones
              onPrimary: Colors
                  .white, // Cambia el color del texto del botón seleccionar
            ),
            dialogBackgroundColor:
                Colors.grey[200], // Cambia el color del fondo del diálogo
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      fechaController.text = pickedDate.toString().substring(0, 10);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Gasto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                TextFormField(
                  controller: motivoController,
                  decoration: const InputDecoration(labelText: 'Motivo'),
                ),
                TextFormField(
                  controller: montoController,
                  decoration: InputDecoration(
                    labelText: 'Monto',
                    prefixText: '\$',
                  ),
                ),
                TextFormField(
                  controller: fechaController,
                  decoration: const InputDecoration(labelText: 'Fecha'),
                  onTap: () {
                    pickDate();
                  },
                ),
                const SizedBox(height: 20),
                DropdownButtonFormField<int>(
                  value: selectedUnit,
                  onChanged: (int? newValue) {
                    setState(() {
                      selectedUnit = newValue;
                    });
                  },
                  decoration: const InputDecoration(
                    labelText: 'Unidad',
                  ),
                  items: unitOptions.map((int value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text(value.toString()),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                if (selectedImage != null)
                  Container(
                    width: 150,
                    height: 300,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        selectedImage!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
              ],
            ),
            Positioned(
              top: 535,
              left: 100,
              child: ElevatedButton.icon(
                onPressed: pickImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 124, 8, 8),
                  foregroundColor: Colors.white,
                ),
                icon: Icon(Icons.add_photo_alternate),
                label: Text('Agregar Imagen'),
              ),
            ),
            Positioned(
              top: 580,
              left: 130,
              child: ElevatedButton(
                onPressed: () async {
                  String motivo = motivoController.text;
                  String monto = montoController.text;
                  String fecha = fechaController.text;

                  await sendToServer(
                      motivo, monto, fecha, selectedUnit, selectedImage);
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
            ),
          ],
        ),
      ),
    );
  }
}
