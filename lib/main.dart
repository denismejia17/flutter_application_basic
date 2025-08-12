import 'package:flutter/material.dart';

// Importar los widgets
import 'titulo_widget.dart';
import 'texto_widget.dart';
import 'actividad001.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              TituloWidget(texto: "AAaaAA"),
              SizedBox(height: 12),
              TextoWidget(texto: "Esta es la primera lección del curso."),
              SizedBox(height: 12),
              Actividad001Widget(),  // <-- Aquí muestras tu actividad
            ],
          ),
        ),
      ),
    );
  }
}