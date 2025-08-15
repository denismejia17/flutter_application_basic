import 'package:flutter/material.dart';

class Metodoactividad002 extends StatefulWidget {
  const Metodoactividad002({super.key});

  @override
  State<Metodoactividad002> createState() => _Metodoactividad002State();
}

class _Metodoactividad002State extends State<Metodoactividad002> {
  final Map<int, String> respuestasUsuario = {};
  final Map<int, String> respuestasCorrectas = {
    0: "A la montaña.",
    1: "A un lado de un pino",
    2: "Se sintió a gusto",
    3: "gusano",
    4: "amigo",
  };

  int? puntaje;

  void calificar() {
    int total = 0;
    respuestasCorrectas.forEach((index, correcta) {
      final respuesta = respuestasUsuario[index]?.trim().toLowerCase();
      if (respuesta == correcta.trim().toLowerCase()) {
        total++;
      }
    });

    setState(() {
      puntaje = total;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        PreguntaOpcionMultiple(
          index: 0,
          pregunta: "¿A dónde salió Domingo?",
          opciones: ["A la montaña.", "A la milpa", "A la casa de su tío."],
          onRespuesta: (respuesta) => respuestasUsuario[0] = respuesta,
        ),
        PreguntaOpcionMultiple(
          index: 1,
          pregunta: "¿Dónde se sentó Domingo?",
          opciones: ["A un lado de un pino", "En la milpa", "En la casa"],
          onRespuesta: (respuesta) => respuestasUsuario[1] = respuesta,
        ),
        PreguntaOpcionMultiple(
          index: 2,
          pregunta: "¿Cómo se sintió Domingo en la montaña?",
          opciones: ["Se sintió muy solo", "Se sintió a gusto", "No sintió nada"],
          onRespuesta: (respuesta) => respuestasUsuario[2] = respuesta,
        ),
        PreguntaAbierta(
          index: 3,
          pregunta: "Domingo tomó algo con su mano: un",
          onRespuesta: (respuesta) => respuestasUsuario[3] = respuesta,
        ),
        PreguntaAbierta(
          index: 4,
          pregunta: "El gusano es ? de Domingo y Domingo es ? del gusano.",
          onRespuesta: (respuesta) => respuestasUsuario[4] = respuesta,
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: calificar,
          child: const Text("Calificar"),
        ),
        if (puntaje != null)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              "Tu puntaje es: $puntaje / ${respuestasCorrectas.length}",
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

class PreguntaOpcionMultiple extends StatefulWidget {
  final int index;
  final String pregunta;
  final List<String> opciones;
  final Function(String) onRespuesta;

  const PreguntaOpcionMultiple({
    super.key,
    required this.index,
    required this.pregunta,
    required this.opciones,
    required this.onRespuesta,
  });

  @override
  State<PreguntaOpcionMultiple> createState() => _PreguntaOpcionMultipleState();
}

class _PreguntaOpcionMultipleState extends State<PreguntaOpcionMultiple> {
  String? seleccion;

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
              widget.pregunta,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            ...widget.opciones.map((opcion) => GestureDetector(
                  onTap: () {
                    setState(() {
                      seleccion = opcion;
                      widget.onRespuesta(opcion);
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: seleccion == opcion
                          ? Colors.deepPurple[100]
                          : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.deepPurple, width: 1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(opcion),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class PreguntaAbierta extends StatefulWidget {
  final int index;
  final String pregunta;
  final Function(String) onRespuesta;

  const PreguntaAbierta({
    super.key,
    required this.index,
    required this.pregunta,
    required this.onRespuesta,
  });

  @override
  State<PreguntaAbierta> createState() => _PreguntaAbiertaState();
}

class _PreguntaAbiertaState extends State<PreguntaAbierta> {
  final TextEditingController _controller = TextEditingController();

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
              widget.pregunta,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              onChanged: widget.onRespuesta,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Escribe tu respuesta",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

