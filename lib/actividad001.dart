import 'package:flutter/material.dart';

class Actividad001Widget extends StatefulWidget {
  const Actividad001Widget({super.key});

  @override
  State<Actividad001Widget> createState() => _Actividad001WidgetState();
}

class _Actividad001WidgetState extends State<Actividad001Widget> {
  final List<Offset> puntos = [];

  // Tamaño fijo para el área de dibujo
  final double anchoArea = double.infinity; // usamos ancho completo
  late double altoArea;

  @override
  Widget build(BuildContext context) {
    altoArea = MediaQuery.of(context).size.height / 2;

    return Center(
      child: Container(
        width: double.infinity,
        height: altoArea,
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.blueAccent,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return GestureDetector(
              onPanUpdate: (details) {
                // Obtener posición local respecto al Container
                RenderBox box = context.findRenderObject() as RenderBox;
                Offset localPosition = box.globalToLocal(details.globalPosition);

                // Limitar puntos al tamaño del container
                double dx = localPosition.dx.clamp(0.0, constraints.maxWidth);
                double dy = localPosition.dy.clamp(0.0, constraints.maxHeight);

                setState(() {
                  puntos.add(Offset(dx, dy));
                });
              },
              onPanEnd: (details) {
                setState(() {
                  puntos.add(Offset.infinite); // marcador para separar líneas
                });
              },
              child: CustomPaint(
                painter: _DibujoPainter(puntos),
                size: Size(constraints.maxWidth, constraints.maxHeight),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DibujoPainter extends CustomPainter {
  final List<Offset> puntos;

  _DibujoPainter(this.puntos);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < puntos.length - 1; i++) {
      if (puntos[i] != Offset.infinite && puntos[i + 1] != Offset.infinite) {
        canvas.drawLine(puntos[i], puntos[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DibujoPainter oldDelegate) => true;
}

