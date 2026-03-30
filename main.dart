import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(MaterialApp(
    home: MiPantalla(),
  ));
}
class MiPantalla extends StatefulWidget {
  @override
  _MiPantallaState createState() => _MiPantallaState();
}
class _MiPantallaState extends State<MiPantalla> {
  int contadorSegundos = 0;
  double tamanoTexto = 20;
  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        contadorSegundos++;
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicios'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Contador
          Text(
            'Contador: $contadorSegundos',
            style: TextStyle(fontSize: tamanoTexto),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    tamanoTexto++;
                  });
                },
                child: Text('+'),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    tamanoTexto--;
                  });
                },
                child: Text('-'),
              ),
            ],
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                contadorSegundos = 0;
              });
            },
            child: Text('Reiniciar'),
          ),
        ],
      ),
    );
  }
}