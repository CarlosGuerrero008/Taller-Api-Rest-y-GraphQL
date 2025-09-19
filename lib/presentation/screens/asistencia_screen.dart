// lib/screens/asistencia_screen.dart
import 'package:flutter/material.dart';
import '../../data/application/usecases/simulated_api.dart';

class AsistenciaScreen extends StatefulWidget {
  final Map<String, dynamic> currentUser;
  const AsistenciaScreen({super.key, required this.currentUser});

  @override
  State<AsistenciaScreen> createState() => _AsistenciaScreenState();
}

class _AsistenciaScreenState extends State<AsistenciaScreen> {
  String result = "";

  void _registrar(int studentId, bool presente) {
    asistenciaDB.add({"studentId": studentId, "presente": presente});
    setState(() => result = "Asistencia registrada para id $studentId");
  }

  @override
  Widget build(BuildContext context) {
    final isProfesor = widget.currentUser['id'] == 1;
    final students = usuariosSimulados.where((u) => u['id'] != 1).toList();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          if (isProfesor)
            ...students.map((student) => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(student['name']),
                    Row(
                      children: [
                        ElevatedButton(
                            onPressed: () => _registrar(student['id'], true),
                            child: const Text("Presente")),
                        const SizedBox(width: 5),
                        ElevatedButton(
                            onPressed: () => _registrar(student['id'], false),
                            child: const Text("Ausente")),
                      ],
                    )
                  ],
                )),
          if (!isProfesor)
            Expanded(
              child: ListView(
                children: asistenciaDB
                    .where((a) => a['studentId'] == widget.currentUser['id'])
                    .map((a) => ListTile(
                          title: Text("Falta: ${a['presente'] ? 'No' : 'Sí'}"),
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
