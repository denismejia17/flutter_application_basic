import 'package:flutter/material.dart';

class Metodoactividad005 extends StatefulWidget {
  const Metodoactividad005({super.key});

  @override
  State<Metodoactividad005> createState() => _Metodoactividad005State();
}

class _Metodoactividad005State extends State<Metodoactividad005> {
  final List<_ItemVocabulario> items = [
    "goma", "gato", "gusano", "Guatemala", "mago", "guacal",
    "aguacate", "agua", "lago", "guante", "golosina", "gota"
  ].map((palabra) => _ItemVocabulario(nombre: palabra, imagen: "lib/imagenes/$palabra.png")).toList();

  int? puntaje;

  void calificar() {
    int total = 0;
    for (var item in items) {
      if (item.respuesta.trim().toLowerCase() == item.nombre.toLowerCase()) {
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
          "4. Aprendo y escribo el vocabulario:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
        const SizedBox(height: 12),
        ...items.map((item) => _ItemVocabularioWidget(
              item: item,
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
              "Tu puntaje es: $puntaje / ${items.length}",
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

class _ItemVocabulario {
  final String nombre;
  final String imagen;
  String respuesta = "";

  _ItemVocabulario({required this.nombre, required this.imagen});
}

class _ItemVocabularioWidget extends StatelessWidget {
  final _ItemVocabulario item;
  final VoidCallback onCambio;

  const _ItemVocabularioWidget({
    super.key,
    required this.item,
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
            Image.asset(
              item.imagen,
              height: 100,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Text("Imagen no encontrada"),
            ),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Escribe la palabra",
              ),
              onChanged: (valor) {
                item.respuesta = valor;
                onCambio();
              },
            ),
          ],
        ),
      ),
    );
  }
}
