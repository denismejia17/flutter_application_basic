import 'package:flutter/material.dart';

class Metodoactividad003 extends StatefulWidget {
  const Metodoactividad003({super.key});

  @override
  State<Metodoactividad003> createState() => _Metodoactividad003State();
}

class _Metodoactividad003State extends State<Metodoactividad003> {
  final List<_Oracion> oraciones = [
    _Oracion(
      palabras: ["La", "moño.", "gata", "un", "tiene"],
      correcta: "La gata tiene un moño.",
    ),
    _Oracion(
      palabras: ["goma", "Tengo", "en", "dedo.", "el"],
      correcta: "Tengo goma en el dedo.",
    ),
    _Oracion(
      palabras: ["gusano", "es", "El", "delgado."],
      correcta: "El gusano es delgado.",
    ),
    _Oracion(
      palabras: ["amiga", "Mi", "toma", "agua."],
      correcta: "Mi amiga toma agua.",
    ),
  ];

  int? puntaje;

  void calificar() {
    int total = 0;
    for (var oracion in oraciones) {
      if (oracion.oracionUsuario.join(" ") == oracion.correcta) {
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
        ...oraciones.map((oracion) => _OracionWidget(
              oracion: oracion,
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
              "Tu puntaje es: $puntaje / ${oraciones.length}",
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

class _Oracion {
  final List<String> palabras;
  final String correcta;
  List<String> oracionUsuario = [];

  _Oracion({required this.palabras, required this.correcta});
}

class _OracionWidget extends StatelessWidget {
  final _Oracion oracion;
  final VoidCallback onCambio;

  const _OracionWidget({
    super.key,
    required this.oracion,
    required this.onCambio,
  });

  @override
  Widget build(BuildContext context) {
    final disponibles = oracion.palabras
        .where((p) => !oracion.oracionUsuario.contains(p))
        .toList();

    return Card(
      color: Colors.deepPurple[50],
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Ordena las palabras:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: disponibles.map((palabra) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple[100],
                    foregroundColor: Colors.deepPurple[900],
                  ),
                  onPressed: () {
                    oracion.oracionUsuario.add(palabra);
                    onCambio();
                  },
                  child: Text(palabra),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Text(
              "Tu oración:",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            Wrap(
              spacing: 8,
              children: oracion.oracionUsuario.map((palabra) {
                return Chip(
                  label: Text(palabra),
                  deleteIcon: const Icon(Icons.close),
                  onDeleted: () {
                    oracion.oracionUsuario.remove(palabra);
                    onCambio();
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
