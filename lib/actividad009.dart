import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';

class Metodoactividad009 extends StatefulWidget {
  const Metodoactividad009({super.key});

  @override
  State<Metodoactividad009> createState() => _Metodoactividad009State();
}

class _Metodoactividad009State extends State<Metodoactividad009> {
  final List<String> imagenes = ["gato", "gota", "aguacate", "lago"];
  late final List<String> palabras;

  final Map<int, Offset> puntosImagenes = {};
  final Map<int, Offset> puntosPalabras = {};
  final List<Map<String, int>> conexiones = [];

  Offset? puntoInicio;
  Offset? puntoActual;
  String? ladoInicio;
  int? indexInicio;

  final Map<String, ui.Image> imagenesCargadas = {};

  @override
  void initState() {
    super.initState();
    palabras = List.from(imagenes)..shuffle();
    _cargarImagenes();
  }

  Future<void> _cargarImagenes() async {
    for (var nombre in imagenes) {
      final data = await rootBundle.load('lib/imagenes/$nombre.png');
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      imagenesCargadas[nombre] = frame.image;
    }
    setState(() {});
  }

  void validarConexiones() {
    int correctas = 0;
    for (var conexion in conexiones) {
      if (imagenes[conexion["imagen"]!] == palabras[conexion["palabra"]!]) {
        correctas++;
      }
    }

    final mensaje = correctas == imagenes.length
        ? "¡Muy bien! Todas las conexiones son correctas."
        : "Tienes $correctas de ${imagenes.length} correctas.";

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Actividad 009"),
        backgroundColor: Colors.deepPurple,
      ),
      body: 

Column(
  children: [
    SizedBox(
      height: 300,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double ancho = constraints.maxWidth;
          final double alto = 300;

          return GestureDetector(
            onPanStart: (details) {
              final pos = details.localPosition;
              for (var entry in puntosImagenes.entries) {
                if ((entry.value - pos).distance < 15) {
                  setState(() {
                    puntoInicio = entry.value;
                    ladoInicio = "imagen";
                    indexInicio = entry.key;
                    puntoActual = pos;
                  });
                  return;
                }
              }
              for (var entry in puntosPalabras.entries) {
                if ((entry.value - pos).distance < 15) {
                  setState(() {
                    puntoInicio = entry.value;
                    ladoInicio = "palabra";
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
            onPanEnd: (_) {
              if (puntoInicio != null && puntoActual != null) {
                if (ladoInicio == "imagen") {
                  for (var entry in puntosPalabras.entries) {
                    if ((entry.value - puntoActual!).distance < 15) {
                      final yaConectado = conexiones.any((c) =>
                          c["imagen"] == indexInicio! || c["palabra"] == entry.key);

                      if (!yaConectado) {
                        conexiones.add({
                          "imagen": indexInicio!,
                          "palabra": entry.key,
                        });
                      }
                    }
                  }
                } else if (ladoInicio == "palabra") {
                  for (var entry in puntosImagenes.entries) {
                    if ((entry.value - puntoActual!).distance < 15) {
                      final yaConectado = conexiones.any((c) =>
                          c["imagen"] == entry.key || c["palabra"] == indexInicio!);

                      if (!yaConectado) {
                        conexiones.add({
                          "imagen": entry.key,
                          "palabra": indexInicio!,
                        });
                      }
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
              painter: _ActividadImagenesPainter(
                imagenes: imagenes,
                palabras: palabras,
                puntosImagenes: puntosImagenes,
                puntosPalabras: puntosPalabras,
                conexiones: conexiones,
                puntoInicio: puntoInicio,
                puntoActual: puntoActual,
                imagenesCargadas: imagenesCargadas,
              ),
            ),
          );
        },
      ),
    ),

    const SizedBox(height: 20),

    // 🔄 Botón de reinicio
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Reiniciar conexiones",
            color: Colors.deepPurple,
            onPressed: () {
              setState(() {
                conexiones.clear();
              });
            },
          ),
        ],
      ),
    ),

    // ✅ Botón de validación
    ElevatedButton(
      onPressed: validarConexiones,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      child: const Text("Validar"),
    ),
  ],
),

    );
  }
}

class _ActividadImagenesPainter extends CustomPainter {
  final List<String> imagenes;
  final List<String> palabras;
  final Map<int, Offset> puntosImagenes;
  final Map<int, Offset> puntosPalabras;
  final List<Map<String, int>> conexiones;
  final Offset? puntoInicio;
  final Offset? puntoActual;
  final Map<String, ui.Image> imagenesCargadas;

  _ActividadImagenesPainter({
    required this.imagenes,
    required this.palabras,
    required this.puntosImagenes,
    required this.puntosPalabras,
    required this.conexiones,
    required this.imagenesCargadas,
    this.puntoInicio,
    this.puntoActual,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paintLinea = Paint()
      ..color = Colors.deepPurple
      ..strokeWidth = 2;

    final paintPunto = Paint()..color = Colors.deepPurple;

    final double espacio = size.height / imagenes.length;

    for (int i = 0; i < imagenes.length; i++) {
      final y = espacio * i + espacio / 2;
      final offsetImagen = Offset(20, y - 25);
      final offsetPunto = Offset(80, y);

      final img = imagenesCargadas[imagenes[i]];
      if (img != null) {
        canvas.drawImageRect(
          img,
          Rect.fromLTWH(0, 0, img.width.toDouble(), img.height.toDouble()),
          Rect.fromLTWH(offsetImagen.dx, offsetImagen.dy, 50, 50),
          Paint(),
        );
      }

      canvas.drawCircle(offsetPunto, 6, paintPunto);
      puntosImagenes[i] = offsetPunto;
    }

    for (int i = 0; i < palabras.length; i++) {
      final y = espacio * i + espacio / 2;
      final offsetTexto = Offset(size.width - 100, y - 10);
      final offsetPunto = Offset(size.width - 120, y);

      final tp = TextPainter(
        text: TextSpan(
          text: palabras[i],
          style: const TextStyle(color: Colors.deepPurple, fontSize: 16),
        ),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, offsetTexto);

      canvas.drawCircle(offsetPunto, 6, paintPunto);
      puntosPalabras[i] = offsetPunto;
    }

    for (var c in conexiones) {
      final p1 = puntosImagenes[c["imagen"]!]!;
      final p2 = puntosPalabras[c["palabra"]!]!;
      canvas.drawLine(p1, p2, paintLinea);
    }

    if (puntoInicio != null && puntoActual != null) {
      canvas.drawLine(puntoInicio!, puntoActual!, paintLinea);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
