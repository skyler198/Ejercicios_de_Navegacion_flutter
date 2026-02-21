import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => pantalla1(),
        '/pantalla2': (context) => pantalla2(),
        '/pantalla3': (context) => pantalla3(),
        '/final': (context) => FinalScreen(),
      },
    );
  }
}


class pantalla1 extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nombre = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return wizardBase(
      context,
      subtitulo: "Ingresa tu nombre",
      icono: Icons.person,
      child: Form(
        key: _formKey,
        child: TextFormField(
          controller: nombre,
          decoration: campoDecorado("Nombre", Icons.person),
          validator: (value) {
            if (value == null || value.trim().length < 3) {
              return "Debe tener al menos 3 letras";
            }
            return null;
          },
        ),
      ),
      onNext: () {
        if (_formKey.currentState!.validate()) {
          Navigator.pushNamed(
            context,
            '/step2',
            arguments: nombre.text,
          );
        }
      },
    );
  }
}


class pantalla2 extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  TextEditingController edad = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final nombre = ModalRoute.of(context)!.settings.arguments;

    return wizardBase(
      context,
      subtitulo: "Ingresa tu edad",
      icono: Icons.cake,
      child: Form(
        key: _formKey,
        child: TextFormField(
          controller: edad,
          keyboardType: TextInputType.number,
          decoration: campoDecorado("Edad", Icons.cake),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ingrese su edad";
            }
            if (int.tryParse(value) == null) {
              return "Solo se permiten números";
            }
            return null;
          },
        ),
      ),
      onNext: () {
        if (_formKey.currentState!.validate()) {
          Navigator.pushNamed(
            context,
            '/step3',
            arguments: [nombre, edad.text],
          );
        }
      },
    );
  }
}


class pantalla3 extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  TextEditingController correo = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as List;

    return wizardBase(
      context,
      subtitulo: "Ingresa tu correo",
      icono: Icons.email,
      child: Form(
        key: _formKey,
        child: TextFormField(
          controller: correo,
          decoration: campoDecorado("Correo", Icons.email),
          validator: (value) {
            if (value == null || !value.endsWith("@gmail.com")) {
              return "Correo inválido";
            }
            return null;
          },
        ),
      ),
      onNext: () {
        if (_formKey.currentState!.validate()) {
          Navigator.pushNamed(
            context,
            '/final',
            arguments: [...data, correo.text],
          );
        }
      },
      botonTexto: "Finalizar",
    );
  }
}


class FinalScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as List;

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade200,

      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 12,
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle,
                  size: 70, color: Colors.deepPurple.shade700),
              SizedBox(height: 15),
              Text(
                "Datos Registrados",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple.shade700,
                ),
              ),
              SizedBox(height: 20),
              dato("Nombre", data[0]),
              dato("Edad", data[1]),
              dato("Correo", data[2]),
            ],
          ),
        ),
      ),
    );
  }
}


Widget wizardBase(
    BuildContext context, {
      required String subtitulo,
      required IconData icono,
      required Widget child,
      required VoidCallback onNext,
      String botonTexto = "Siguiente",
    }) {
  return Scaffold(
    backgroundColor: Colors.deepPurple.shade200,
    appBar: AppBar(
      backgroundColor: Colors.deepPurple.shade200,
      elevation: 0,
    ),
    body: Center(
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 12,
              )
            ],
          ),
          child: SizedBox(
            width: 320,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icono,
                    size: 70, color: Colors.deepPurple.shade700),
                SizedBox(height: 10),
                Text(
                  subtitulo,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple.shade700,
                  ),
                ),
                SizedBox(height: 25),
                child,
                SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      botonTexto,
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    onPressed: onNext,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    ),
  );
}


InputDecoration campoDecorado(String texto, IconData icono) {
  return InputDecoration(
    labelText: texto,
    prefixIcon: Icon(icono, color: Colors.deepPurple),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.deepPurple, width: 2),
    ),
  );
}

Widget dato(String titulo, String valor) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$titulo:",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          valor,
          style: TextStyle(
            fontSize: 16,
            color: Colors.deepPurple.shade700,
          ),
        ),
      ],
    ),
  );
}