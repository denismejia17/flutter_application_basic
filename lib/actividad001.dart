import 'package:flutter/material.dart';
import 'dart:ui';

class ActividadWidget extends StatefulWidget {
  const ActividadWidget({super.key});

  @override
  State<ActividadWidget> createState() => _ActividadWidgetState();
}

class _ActividadWidgetState extends State<ActividadWidget> {
  final List<Color> colores = [Colors.red, Colors.green, Colors.blue];
  final List<String> nombres = ["Rojo", "Verde", "Azul"];
  

  void validarConexiones() {
  int correctas = 0;

  for (var conexion in conexiones) {
    if (conexion["color"] == conexion["nombre"]) {
      correctas++;
    }
  }

  final mensaje = correctas == colores.length
      ? "¡Muy bien! Todas las conexiones son correctas."
      : "Tienes $correctas de ${colores.length} correctas.";

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Resultado"),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("OK"),
        ),
      ],
    ),
  );
}

  // Posiciones de puntos
  final Map<int, Offset> puntosColores = {};
  final Map<int, Offset> puntosNombres = {};

  // Conexiones hechas
  final List<Map<String, int>> conexiones = [];

  Offset? puntoInicio;
  Offset? puntoActual;
  String? ladoInicio; // "color" o "nombre"
  int? indexInicio;

  @override
  Widget build(BuildContext context) {
    return Column(
  children: [
    SizedBox(
      height: 250,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double ancho = constraints.maxWidth;
          final double alto = 250;

          return GestureDetector(
            onPanStart: (details) {
              final pos = details.localPosition;
              for (var entry in puntosColores.entries) {
                if ((entry.value - pos).distance < 15) {
                  setState(() {
                    puntoInicio = entry.value;
                    ladoInicio = "color";
                    indexInicio = entry.key;
                    puntoActual = pos;
                  });
                  return;
                }
              }
              for (var entry in puntosNombres.entries) {
                if ((entry.value - pos).distance < 15) {
                  setState(() {
                    puntoInicio = entry.value;
                    ladoInicio = "nombre";
                    indexInicio = entry.key;
                    puntoActual = pos;
                  });
                  return;
                }
              }
            },
            onPanUpdate: (details) {
              if (puntoInicio != null) {
                setState(() {
                  puntoActual = details.localPosition;
                });
              }
            },
            onPanEnd: (details) {
              if (puntoInicio != null && puntoActual != null) {
                if (ladoInicio == "color") {
                  for (var entry in puntosNombres.entries) {
                    if ((entry.value - puntoActual!).distance < 15) {
                      conexiones.add({
                        "color": indexInicio!,
                        "nombre": entry.key,
                      });
                    }
                  }
                } else if (ladoInicio == "nombre") {
                  for (var entry in puntosColores.entries) {
                    if ((entry.value - puntoActual!).distance < 15) {
                      conexiones.add({
                        "color": entry.key,
                        "nombre": indexInicio!,
                      });
                    }
                  }
                }
              }
              setState(() {
                puntoInicio = null;
                puntoActual = null;
                ladoInicio = null;
                indexInicio = null;
              });
            },
            child: CustomPaint(
              size: Size(ancho, alto),
              painter: _ActividadPainter(
                colores: colores,
                nombres: nombres,
                puntosColores: puntosColores,
                puntosNombres: puntosNombres,
                conexiones: conexiones,
                puntoInicio: puntoInicio,
                puntoActual: puntoActual,
              ),
            ),
          );
        },
      ),
    ),
    const SizedBox(height: 20),
    ElevatedButton(
      onPressed: validarConexiones,
      child: const Text("Validar"),
    ),
  ],
   );

  }
}

class _ActividadPainter extends CustomPainter {
  final List<Color> colores;
  final List<String> nombres;
  final Map<int, Offset> puntosColores;
  final Map<int, Offset> puntosNombres;
  final List<Map<String, int>> conexiones;
  final Offset? puntoInicio;
  final Offset? puntoActual;

  _ActividadPainter({
    required this.colores,
    required this.nombres,
    required this.puntosColores,
    required this.puntosNombres,
    required this.conexiones,
    this.puntoInicio,
    this.puntoActual,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paintLinea = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    final paintPunto = Paint()..color = Colors.black;

    final double espacio = size.height / colores.length;

    // Dibujar colores y sus puntos
    for (int i = 0; i < colores.length; i++) {
      final y = espacio * i + espacio / 2;
      final offsetCirculo = Offset(40, y);
      final offsetPunto = Offset(80, y);

      canvas.drawCircle(offsetCirculo, 20, Paint()..color = colores[i]);
      canvas.drawCircle(offsetPunto, 6, paintPunto);

      puntosColores[i] = offsetPunto;
    }

    // Dibujar nombres y sus puntos
    for (int i = 0; i < nombres.length; i++) {
      final y = espacio * i + espacio / 2;
      final offsetTexto = Offset(size.width - 100, y - 10);
      final offsetPunto = Offset(size.width - 120, y);

      final tp = TextPainter(
        text: TextSpan(
          text: nombres[i],
          style: const TextStyle(color: Colors.black, fontSize: 16),
        ),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, offsetTexto);

      canvas.drawCircle(offsetPunto, 6, paintPunto);
      puntosNombres[i] = offsetPunto;
    }

    // Dibujar conexiones hechas
    for (var c in conexiones) {
      final p1 = puntosColores[c["color"]!]!;
      final p2 = puntosNombres[c["nombre"]!]!;
      canvas.drawLine(p1, p2, paintLinea);
    }

    // Dibujar línea en tiempo real
    if (puntoInicio != null && puntoActual != null) {
      canvas.drawLine(puntoInicio!, puntoActual!, paintLinea);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

