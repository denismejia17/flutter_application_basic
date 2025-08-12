import 'package:flutter/material.dart';

class TextoWidget extends StatelessWidget {
  final String texto;

  const TextoWidget({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12), // Espaciado interno
      decoration: BoxDecoration(
        color: Colors.lightBlue[100], // Celeste pastel
        border: Border.all(
          color: Colors.black54, // Color del borde
          width: 1.5, // Grosor del borde
        ),
        borderRadius: BorderRadius.circular(8), // Bordes redondeados
      ),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 18,
          color: Colors.black, // Texto negro
        ),
      ),
    );
  }
}
