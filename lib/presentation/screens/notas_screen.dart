// lib/screens/notas_screen.dart
import 'package:flutter/material.dart';
import '../../data/application/usecases/simulated_api.dart';

class NotasScreen extends StatefulWidget {
  final Map<String, dynamic> currentUser;
  const NotasScreen({super.key, required this.currentUser});

  @override
  State<NotasScreen> createState() => _NotasScreenState();
}

class _NotasScreenState extends State<NotasScreen> {
  String result = "";
  Map<int, TextEditingController> _controllers = {};

  void _guardarNota(int studentId, double nota) {
    notasDB.add({"studentId": studentId, "nota": nota});
    setState(() => result = "Nota registrada para id $studentId");
  }

  @override
  Widget build(BuildContext context) {
    final isProfesor = widget.currentUser['id'] == 1;
    final students = usuariosSimulados.where((u) => u['id'] != 1).toList();

    // Inicializar controllers para cada estudiante
    for (var student in students) {
      _controllers.putIfAbsent(student['id'], () => TextEditingController());
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          if (isProfesor)
            Expanded(
              child: ListView(
                children: students.map((student) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(student['name'])),
                        SizedBox(
                          width: 60,
                          child: TextField(
                            controller: _controllers[student['id']],
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(hintText: "Nota"),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            final nota = double.tryParse(
                                    _controllers[student['id']]!.text) ??
                                0;
                            _guardarNota(student['id'], nota);
                            _controllers[student['id']]!.clear();
                          },
                          child: const Text("Guardar"),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          if (!isProfesor)
            Expanded(
              child: ListView(
                children: notasDB
                    .where((n) => n['studentId'] == widget.currentUser['id'])
                    .map((n) => ListTile(
                          title: Text("Nota: ${n['nota']}"),
                        ))
                    .toList(),
              ),
            ),
          const SizedBox(height: 20),
          Text(result),
        ],
      ),
    );
  }
}
