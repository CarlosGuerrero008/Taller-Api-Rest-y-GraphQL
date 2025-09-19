// lib/data/simulated_api.dart

List<Map<String, dynamic>> usuariosSimulados = [
  {"id": 1, "name": "Leanne Graham", "email": "Sincere@april.biz"},
  {"id": 2, "name": "Ervin Howell", "email": "Shanna@melissa.tv"},
  {"id": 3, "name": "Clementine Bauch", "email": "Nathan@yesenia.net"},
  {"id": 4, "name": "Patricia Lebsack", "email": "Julianne.OConner@kory.org"},
  {"id": 5, "name": "Chelsey Dietrich", "email": "Lucio_Hettinger@annie.ca"},
  {"id": 6, "name": "Mrs. Dennis Schulist", "email": "Karley_Dach@jasper.info"},
  {"id": 7, "name": "Kurtis Weissnat", "email": "Telly.Hoeger@billy.biz"},
  {"id": 8, "name": "Nicholas Runolfsdottir V", "email": "Sherwood@rosamond.me"},
  {"id": 9, "name": "Glenna Reichert", "email": "Chaim_McDermott@dana.io"},
  {"id": 10, "name": "Clementina DuBuque", "email": "Rey.Padberg@karina.biz"},
];

class RestApiSimulado {
  Future<List<Map<String, dynamic>>> getUsuarios() async {
    await Future.delayed(const Duration(seconds: 1));
    return usuariosSimulados;
  }

  Future<Map<String, dynamic>?> getUsuario(int id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return usuariosSimulados.firstWhere((u) => u['id'] == id, orElse: () => {});
  }
}

class GraphqlApiSimulado {
  Future<List<Map<String, dynamic>>> queryUsuarios({String? emailContains}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return usuariosSimulados
        .where((u) => emailContains == null || u['email'].contains(emailContains))
        .toList();
  }
}

// Datos de notas y asistencia
List<Map<String, dynamic>> notasDB = [];
List<Map<String, dynamic>> asistenciaDB = [];
