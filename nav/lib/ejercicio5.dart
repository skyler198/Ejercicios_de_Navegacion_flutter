import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}


class Estudiante {
  String nombre;
  String codigo;
  String carrera;

  Estudiante(this.nombre, this.codigo, this.carrera);
}


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Estudiante> estudiantes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade100,
      appBar: AppBar(
        title: Text("Lista de Estudiantes"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple.shade200,
      ),
      body: estudiantes.isEmpty
          ? Center(
        child: Text(
          "No hay estudiantes registrados",
          style: TextStyle(
            fontSize: 16,
            color: Colors.deepPurple.shade700,
          ),
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: estudiantes.length,
        itemBuilder: (context, i) {
          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepPurple.shade700,
                child: Text(
                  estudiantes[i].nombre[0].toUpperCase(),
                  style: TextStyle(color: Colors.white),
                ),
              ),
              title: Text(estudiantes[i].nombre),
              subtitle: Text(
                  "Código: ${estudiantes[i].codigo}\nCarrera: ${estudiantes[i].carrera}"),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple.shade700,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final nuevo = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddScreen()),
          );

          if (nuevo != null) {
            setState(() {
              estudiantes.add(nuevo);
            });
          }
        },
      ),
    );
  }
}


class AddScreen extends StatefulWidget {
  @override
  _AddScreenState createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController nombre = TextEditingController();
  TextEditingController codigo = TextEditingController();
  TextEditingController carrera = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade200,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(25),
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                )
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.person_add,
                      size: 70, color: Colors.deepPurple.shade700),

                  SizedBox(height: 10),

                  Text(
                    "Agregar Nuevo Estudiante",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple.shade700,
                    ),
                  ),

                  SizedBox(height: 25),

                  TextFormField(
                    controller: nombre,
                    decoration: campoDecorado("Nombre", Icons.person),
                    validator: (v) {
                      if (v == null || v.length < 3) {
                        return "Mínimo 3 letras";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 15),

                  TextFormField(
                    controller: codigo,
                    decoration: campoDecorado("Código", Icons.badge),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return "Ingrese el código";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 15),

                  TextFormField(
                    controller: carrera,
                    decoration:
                    campoDecorado("Carrera", Icons.school),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return "Ingrese la carrera";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.deepPurple.shade700,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        "Guardar",
                        style: TextStyle(
                            color: Colors.white, fontSize: 16),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pop(
                            context,
                            Estudiante(
                              nombre.text,
                              codigo.text,
                              carrera.text,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


InputDecoration campoDecorado(String texto, IconData icono) {
  return InputDecoration(
    labelText: texto,
    prefixIcon: Icon(icono, color: Colors.deepPurple),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
          color: Colors.deepPurple.shade700, width: 2),
    ),
  );
}