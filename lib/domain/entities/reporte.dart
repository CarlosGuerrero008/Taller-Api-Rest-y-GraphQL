// reporte.dart
import 'package:universidad/domain/entities/estudiante.dart';

class Reporte {
  final String titulo;
  final List<Estudiante> estudiantes;

  Reporte({required this.titulo, required this.estudiantes});
}
