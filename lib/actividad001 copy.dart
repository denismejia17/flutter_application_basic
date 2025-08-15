import 'package:flutter/material.dart';

class ActividadGWidget extends StatefulWidget {
  const ActividadGWidget({super.key});

  @override
  State<ActividadGWidget> createState() => _ActividadGWidgetState();
}

class _ActividadGWidgetState extends State<ActividadGWidget> {
  final List<Offset> puntos = [];
  final double cuadroSize = 300;

  // GlobalKey para obtener la referencia del contenedor donde se dibuja
  final GlobalKey _paintKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: cuadroSize,
        height: cuadroSize,
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blueAccent, width: 3),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Stack(
          children: [
            // Letra G punteada detrás
            CustomPaint(
              size: Size(cuadroSize, cuadroSize),
              painter: GPunteadaPainter(),
            ),
            // Área para dibujar
            GestureDetector(
              onPanUpdate: (details) {
                final RenderBox box = _paintKey.currentContext?.findRenderObject() as RenderBox;
                final localPosition = box.globalToLocal(details.globalPosition);

                // Limitar dibujo dentro del cuadro
                final dx = localPosition.dx.clamp(0.0, cuadroSize);
                final dy = localPosition.dy.clamp(0.0, cuadroSize);
                final localClamped = Offset(dx, dy);

                setState(() {
                  puntos.add(localClamped);
                });
              },
              onPanEnd: (_) {
                setState(() {
                  puntos.add(Offset.infinite);
                });
              },
              child: CustomPaint(
                key: _paintKey,
                size: Size(cuadroSize, cuadroSize),
                painter: _DibujoPainter(puntos),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GPunteadaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    // Dibujo simplificado de la G punteada
    path.addArc(
      Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: 100),
      0.2,
      5.8,
    );
    path.moveTo(size.width / 2, size.height / 2 + 20);
    path.lineTo(size.width / 2 + 100, size.height / 2 + 20);

    final paintPuntos = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final pos = metric.getTangentForOffset(distance)!.position;
        canvas.drawCircle(pos, 3, paintPuntos);
        distance += 15;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DibujoPainter extends CustomPainter {
  final List<Offset> puntos;

  _DibujoPainter(this.puntos);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black // Cambiado a negro
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < puntos.length - 1; i++) {
      if (puntos[i] != Offset.infinite && puntos[i + 1] != Offset.infinite) {
        canvas.drawLine(puntos[i], puntos[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DibujoPainter oldDelegate) => true;
}
