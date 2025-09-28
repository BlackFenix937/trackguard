import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:trackguard/dueno.dart';
import 'package:trackguard/chofer.dart';
import 'package:trackguard/admin.dart';

void main() {
  runApp(const LoginApp());
}

class LoginApp extends StatelessWidget {
  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TrackGuard',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginPage(),
      routes: <String, WidgetBuilder>{
        '/LoginPage': (BuildContext context) => const LoginPage(),
        '/Chof_scr': (BuildContext context) => const Chof_scr(),
        '/Due_Scr': (BuildContext context) => const Due_Scr(),
        '/AdminScr': (BuildContext context) => const AdminScr()
      },
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String mensaje = '';

  Future<void> login() async {
    final response = await http.post(
      Uri.parse("https://ear-piercing-instan.000webhostapp.com/login.php"),
      body: {
        "username": emailController.text,
        "password": passwordController.text,
      },
    );

    var dataUser = json.decode(response.body);

    if (dataUser.length == 0) {
      setState(() {
        mensaje = 'Usuario o contraseña incorrectos';
      });
    } else {
      if (dataUser[0]['nivel'] == 'dueño') {
        Navigator.pushReplacementNamed(context, '/Due_Scr');
      } else if (dataUser[0]['nivel'] == 'chofer') {
        Navigator.pushReplacementNamed(context, '/Chof_scr');
      } else if (dataUser[0]['nivel'] == 'admin') {
        Navigator.pushReplacementNamed(context, '/AdminScr');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
        ),
        backgroundColor: const Color.fromARGB(255, 102, 5, 5),
        elevation: 0,
        shadowColor: const Color.fromARGB(255, 102, 5, 5),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 25,
        ),
        title: const Center(
          child: Text(
            'Iniciar sesión',
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20.0),
              child: Image.asset(
                'assets/logo.png',
                width: 230.0,
                height: 170.0,
              ),
            ),
            const Text(
              'Iniciar Sesión en Trackguard',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16.0),
            ),
            const Text(
              'Ingrese su usuario y contraseña sin\nespacios y cuidando las mayúsculas',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12.0),
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Usuario',
              ),
            ),
            const SizedBox(height: 12.0),
            TextFormField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
              ),
            ),
            const SizedBox(height: 24.0),
            ElevatedButton(
              onPressed: () async {
                await login();
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(
                    const Color.fromARGB(255, 124, 8, 8)),
                foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
              ),
              child: const Text('Ingresar'),
            ),
            Text(mensaje),
          ],
        ),
      ),
    );
  }
}
