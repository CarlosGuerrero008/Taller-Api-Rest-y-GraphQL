// lib/screens/reportes_screen.dart
import 'package:flutter/material.dart';
import '../../data/graphql/reportes_api.dart';
import '../../config/graphql_config.dart';
import '../../data/application/usecases/simulated_api.dart';

class ReportesScreen extends StatefulWidget {
  const ReportesScreen({super.key});

  @override
  State<ReportesScreen> createState() => _ReportesScreenState();
}

class _ReportesScreenState extends State<ReportesScreen> {
  late ReportesApi api;
  bool loading = true;
  List<Map<String, dynamic>> estudiantes = [];

  @override
  void initState() {
    super.initState();
    _loadEstudiantes();
  }

  Future<void> _loadEstudiantes() async {
    final client = GraphQLConfig.clientToQuery().value;
    api = ReportesApi(client);
    try {
      final data = await api.fetchReportes();
      setState(() {
        estudiantes = data;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  double _promedio(int studentId) {
    final notas = notasDB.where((n) => n['studentId'] == studentId).toList();
    if (notas.isEmpty) return 0;
    final total = notas.map((n) => n['nota'] as double).reduce((a, b) => a + b);
    return total / notas.length;
  }

  int _faltas(int studentId) {
    final asistencias = asistenciaDB.where((a) => a['studentId'] == studentId).toList();
    return asistencias.where((a) => a['presente'] == false).length;
  }

  @override
  Widget build(BuildContext context) {
    return loading
        ? const Center(child: CircularProgressIndicator())
        : ListView(
            padding: const EdgeInsets.all(16),
            children: estudiantes.map((s) {
              final promedio = _promedio(s['id']);
              final faltas = _faltas(s['id']);
              return Card(
                child: ListTile(
                  title: Text(s['name']),
                  subtitle: Text("Promedio: ${promedio.toStringAsFixed(2)} - Faltas: $faltas"),
                ),
              );
            }).toList(),
          );
  }
}
