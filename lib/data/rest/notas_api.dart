import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/constants.dart';

class NotasApi {
  Future<Map<String, dynamic>> registrarNota(int userId, double nota) async {
    final response = await http.post(
      Uri.parse('${AppConstants.baseUrl}/posts'),
      body: jsonEncode({
        'userId': userId,
        'nota': nota,
        'fecha': DateTime.now().toIso8601String(),
      }),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al registrar nota");
    }
  }
}
