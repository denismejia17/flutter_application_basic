import 'package:flutter/material.dart';

class Metodoactividad006 extends StatefulWidget {
  const Metodoactividad006({super.key});

  @override
  State<Metodoactividad006> createState() => _Metodoactividad006State();
}

class _Metodoactividad006State extends State<Metodoactividad006> {
  final List<_ItemPalabra> items = [
    "goma", "gato", "gusano", "Guatemala", "mago", "guacal",
    "aguacate", "agua", "lago", "guante", "golosina", "gota"
  ].map((palabra) => _ItemPalabra(palabra: palabra)).toList();

  int? puntaje;

  void calificar() {
    int total = 0;
    for (var item in items) {
      if (item.seleccion == item.palabra) {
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
          "6. Selecciona la imagen que corresponde a cada palabra:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
        const SizedBox(height: 12),
        ...items.map((item) => _ItemPalabraWidget(
              item: item,
              opciones: items.map((e) => e.palabra).toList(),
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

class _ItemPalabra {
  final String palabra;
  String? seleccion;

  _ItemPalabra({required this.palabra});
}

class _ItemPalabraWidget extends StatelessWidget {
  final _ItemPalabra item;
  final List<String> opciones;
  final VoidCallback onCambio;

  const _ItemPalabraWidget({
    super.key,
    required this.item,
    required this.opciones,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.palabra,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: item.seleccion,
              hint: const Text("Selecciona la imagen"),
              items: opciones.map((opcion) {
                return DropdownMenuItem(
                  value: opcion,
                  child: Row(
                    children: [
                      Image.asset(
                        'lib/imagenes/$opcion.png',
                        width: 40,
                        height: 40,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.image_not_supported),
                      ),
                      const SizedBox(width: 8),
                      Text(opcion),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (valor) {
                item.seleccion = valor;
                onCambio();
              },
            ),
          ],
        ),
      ),
    );
  }
}
