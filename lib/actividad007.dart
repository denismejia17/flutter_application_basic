import 'package:flutter/material.dart';

class Metodoactividad007 extends StatefulWidget {
  const Metodoactividad007({super.key});

  @override
  State<Metodoactividad007> createState() => _Metodoactividad007State();
}

class _Metodoactividad007State extends State<Metodoactividad007> {
  final List<String> palabras = [
    "goma", "gato", "gusano", "Guatemala", "mago", "guacal",
    "aguacate", "agua", "lago", "guante", "golosina", "gota"
  ];

  final Map<String, String?> respuestas = {};
  int? puntaje;

  void calificar() {
    int total = 0;
    for (var palabra in palabras) {
      if (respuestas[palabra] == palabra) {
        total++;
      }
    }
    setState(() {
      puntaje = total;
    });
  }

  @override
  void initState() {
    super.initState();
    for (var palabra in palabras) {
      respuestas[palabra] = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final disponibles = palabras
        .where((p) => !respuestas.values.contains(p))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Actividad 007"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          // 🖼️ Bloque fijo con imágenes visibles sin scroll
          Container(
  height: 220,
  margin: const EdgeInsets.all(12),
  padding: const EdgeInsets.all(8),
  decoration: BoxDecoration(
    border: Border.all(color: Colors.deepPurple),
    borderRadius: BorderRadius.circular(12),
    color: Colors.deepPurple[50],
  ),
  child: disponibles.isNotEmpty
      ? Wrap(
          spacing: 12,
          runSpacing: 12,
          children: disponibles.map((palabra) {
            return Draggable<String>(
              data: palabra,
              feedback: Image.asset(
                'lib/imagenes/$palabra.png',
                width: 60,
                height: 60,
              ),
              childWhenDragging: Opacity(
                opacity: 0.5,
                child: Image.asset(
                  'lib/imagenes/$palabra.png',
                  width: 60,
                  height: 60,
                ),
              ),
              child: Image.asset(
                'lib/imagenes/$palabra.png',
                width: 60,
                height: 60,
              ),
            );
          }).toList(),
        )
      : const Center(
          child: Text(
            "Todas las imágenes han sido colocadas",
            style: TextStyle(
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
),


          // 📦 Lista scrollable con palabras
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  "7. Arrastra la imagen que corresponde a cada palabra:",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 12),
                ...palabras.map((palabra) => Card(
                      color: Colors.deepPurple[50],
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              palabra,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                            const SizedBox(height: 8),
                            DragTarget<String>(
                              builder: (context, candidateData, rejectedData) {
                                final imagen = respuestas[palabra];
                                return Container(
                                  height: 80,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.deepPurple),
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.white,
                                  ),
                                  child: imagen != null
                                      ? Image.asset(
                                          'lib/imagenes/$imagen.png',
                                          fit: BoxFit.contain,
                                        )
                                      : const Center(
                                          child: Text("Arrastra aquí la imagen"),
                                        ),
                                );
                              },
                              onAccept: (imagen) {
                                setState(() {
                                  respuestas[palabra] = imagen;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    )),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: calificar,
                  child: const Text("Calificar"),
                ),
                if (puntaje != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      "Tu puntaje es: $puntaje / ${palabras.length}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
