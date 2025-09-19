// lib/data/rest/users_api.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/constants.dart';

class UsersApi {
  Future<List<Map<String, dynamic>>> fetchUsers() async {
    final response = await http.get(Uri.parse('${AppConstants.baseUrl}${AppConstants.usersEndpoint}'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((u) => {
        'id': u['id'],
        'name': u['name'],
        'email': u['email'],
      }).toList();
    } else {
      throw Exception('Error al obtener usuarios');
    }
  }
}
