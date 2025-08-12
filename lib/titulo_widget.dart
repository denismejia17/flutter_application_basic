import 'package:flutter/material.dart';

class TituloWidget extends StatelessWidget {
  final String texto;

  const TituloWidget({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    // Validar que el texto tenga exactamente 6 caracteres
    if (texto.length != 6) {
      return const Text(
        "Error: El texto debe tener 6 caracteres",
        style: TextStyle(color: Colors.red),
      );
    }

    return Container(
      color: Colors.cyan[700], // Fondo celeste fuerte
      padding: const EdgeInsets.all(8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          children: [
            TextSpan(
              text: texto.substring(0, 2), // Primeras 2 letras
              style: const TextStyle(color: Colors.white),
            ),
            TextSpan(
              text: texto.substring(2, 4), // Siguientes 2 letras
              style: const TextStyle(color: Colors.black),
            ),
            TextSpan(
              text: texto.substring(4, 6), // Últimas 2 letras
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
