import 'package:flutter/material.dart';

class Metodoactividad004 extends StatefulWidget {
  const Metodoactividad004({super.key});

  @override
  State<Metodoactividad004> createState() => _Metodoactividad004State();
}

class _Metodoactividad004State extends State<Metodoactividad004> {
  final List<_BloqueSeleccion> bloques = [
    _BloqueSeleccion(
      nombreCorrecto: "gato",
      palabras: [
        "gota", "gato", "gota",
        "gato", "goto", "gato",
        "gota", "gato", "gota",
      ],
    ),
    _BloqueSeleccion(
      nombreCorrecto: "gota",
      palabras: [
        "gota", "gato", "gota",
        "gato", "gota", "gato",
        "gota", "gato", "gota",
      ],
    ),
    _BloqueSeleccion(
      nombreCorrecto: "Goyo",
      palabras: [
        "agua", "Goyo", "agua",
        "Goyo", "agua", "Goyo",
        "agua", "Goyo", "agua",
      ],
    ),
    _BloqueSeleccion(
      nombreCorrecto: "agua",
      palabras: [
        "agua", "Goyo", "agua",
        "Goyo", "agua", "Goyo",
        "agua", "Goyo", "agua",
      ],
    ),
  ];

  int? puntaje;

  void calificar() {
  int total = 0;

  for (var bloque in bloques) {
    // Índices de palabras correctas
    final indicesCorrectos = List.generate(
      bloque.palabras.length,
      (i) => bloque.palabras[i] == bloque.nombreCorrecto ? i : null,
    ).whereType<int>().toSet();

    // Si el usuario seleccionó exactamente los correctos
    if (bloque.selecciones.containsAll(indicesCorrectos) &&
        indicesCorrectos.containsAll(bloque.selecciones)) {
      total++;
    }
  }

  setState(() {
    puntaje = total;
  });
}


  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          "5. Selecciona el nombre correcto del dibujo:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
        const SizedBox(height: 12),
        ...bloques.map((bloque) => _BloqueWidget(
              bloque: bloque,
              onCambio: () => setState(() {}),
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
              "Tu puntaje es: $puntaje / ${bloques.length}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),
      ],
    );
  }
}

class _BloqueSeleccion {
  final String nombreCorrecto;
  final List<String> palabras;
  final Set<int> selecciones = {};

  _BloqueSeleccion({required this.nombreCorrecto, required this.palabras});
}

class _BloqueWidget extends StatelessWidget {
  final _BloqueSeleccion bloque;
  final VoidCallback onCambio;

  const _BloqueWidget({
    super.key,
    required this.bloque,
    required this.onCambio,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.deepPurple[50],
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: bloque.palabras.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // 3x3
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final palabra = bloque.palabras[index];
                final seleccionado = bloque.selecciones.contains(index);
                return GestureDetector(
                  onTap: () {
                    if (seleccionado) {
                      bloque.selecciones.remove(index);
                    } else {
                      bloque.selecciones.add(index);
                    }
                    onCambio();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: seleccionado
                          ? Colors.deepPurple[200]
                          : Colors.white,
                      border: Border.all(color: Colors.deepPurple),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      palabra,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Text(
              "Selecciona todas las que digan: ${bloque.nombreCorrecto}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
