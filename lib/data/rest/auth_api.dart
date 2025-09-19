import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/constants.dart';

class AuthApi {
  Future<Map<String, dynamic>> login(String email, String password) async {
    // 👉 JSONPlaceholder no valida contraseñas, así que solo filtramos por email
    final response =
        await http.get(Uri.parse('${AppConstants.baseUrl}${AppConstants.usersEndpoint}'));

    if (response.statusCode == 200) {
      final List users = jsonDecode(response.body);

      final user = users.firstWhere(
        (u) => u['email'].toString().toLowerCase() == email.toLowerCase(),
        orElse: () => null,
      );

      if (user != null) {
        // simulamos login exitoso
        return user;
      } else {
        throw Exception("Usuario no encontrado con ese email");
      }
    } else {
      throw Exception("Error al conectar con API REST");
    }
  }
}
