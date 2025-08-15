import 'package:flutter/material.dart';
import 'package:flutter_application_basic/actividad007.dart';

// Importar los widgets personalizados
//import 'titulo_widget.dart';
//import 'texto_widget.dart';
import 'actividad009.dart';// <- asegura que existe y exporta MetodoActividad002

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Actividad 007"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //const TituloWidget(texto: "AAaaAA"),
              //const SizedBox(height: 12),
              //const TextoWidget(texto: "Une cada color con su nombre."),
              const SizedBox(height: 12),
              Expanded(
                child: Metodoactividad009(), // <- aquí
              ),
            ],
          ),
        ),
      ),
    );
  }
}
