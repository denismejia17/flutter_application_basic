import 'package:flutter/material.dart';

class Metodoactividad008 extends StatefulWidget {
  const Metodoactividad008({super.key});

  @override
  State<Metodoactividad008> createState() => _Metodoactividad008State();
}

class _Metodoactividad008State extends State<Metodoactividad008> {
  final List<Offset> puntos = [];
  final double cuadroSize = 300;
  final GlobalKey _paintKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Actividad 008"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Container(
          width: cuadroSize,
          height: cuadroSize,
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.deepPurple, width: 4),
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: Stack(
            children: [
              // Imagen de fondo
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'lib/imagenes/letraG.png',
                  width: cuadroSize,
                  height: cuadroSize,
                  fit: BoxFit.cover,
                ),
              ),
              // Área para dibujar
              GestureDetector(
                onPanUpdate: (details) {
                  final RenderBox box = _paintKey.currentContext?.findRenderObject() as RenderBox;
                  final localPosition = box.globalToLocal(details.globalPosition);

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
      ..color = Colors.deepPurple
      ..strokeWidth = 6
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
