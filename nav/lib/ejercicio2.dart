import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp (
      home: Pantalla1(),
    );
  }
}

class Pantalla1 extends StatefulWidget {
  @override
  _Pantalla1State createState() => _Pantalla1State();
}

class _Pantalla1State extends State<Pantalla1> {
  TextEditingController a = TextEditingController();
  TextEditingController b = TextEditingController();
  String resultado = "";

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
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: SizedBox(
              width: 320,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "CALCULADORA",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple.shade700,
                    ),
                  ),
                  Text(
                    "Ingresa los números",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.deepPurple.shade500,
                    ),
                  ),

                  SizedBox(height: 20),

                  TextField(
                    controller: a,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Número A",
                      prefixIcon: Icon(Icons.onetwothree_rounded, color: Colors.deepPurple),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  TextField(
                    controller: b,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Número B",
                      prefixIcon: Icon(Icons.onetwothree_rounded, color: Colors.deepPurple),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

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
                      child: Text("Calcular", style: TextStyle(color: Colors.white, fontSize: 16)),
                      onPressed: () async {
                        if (a.text.isNotEmpty && b.text.isNotEmpty) {
                          final res = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => Pantalla2(
                                int.parse(a.text),
                                int.parse(b.text),
                              ),
                            ),
                          );

                          setState(() {
                            resultado = res ?? "";
                          });
                        }
                      },
                    ),
                  ),

                  SizedBox(height: 20),

                  if (resultado.isNotEmpty)
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "Resultado:\n$resultado",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple.shade700,
                        ),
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
}

class Pantalla2 extends StatelessWidget {
  final int a, b;

  Pantalla2(this.a, this.b);

  @override
  Widget build(BuildContext context) {
    int suma = a + b;
    int resta = a - b;
    int multi = a * b;

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade200,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
              )
            ],
          ),
          child: SizedBox(
            width: 300,
            height: 500,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "RESULTADOS",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple.shade700,
                  ),
                ),

                SizedBox(height: 20),

                resultadoCard("Suma", suma),
                resultadoCard("Resta", resta),
                resultadoCard("Multiplicación", multi),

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
                    child: Text("Enviar resultado", style: TextStyle(color: Colors.white, fontSize: 16)),
                    onPressed: () {
                      Navigator.pop(
                        context,
                        "S:$suma  R:$resta  M:$multi",
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget resultadoCard(String titulo, int valor) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text(valor.toString(),
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple.shade700)),
        ],
      ),
    );
  }
}