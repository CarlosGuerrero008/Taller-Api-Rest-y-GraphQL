// lib/data/graphql/reportes_api.dart
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../config/graphql_config.dart';

class ReportesApi {
  final GraphQLClient client;
  ReportesApi(this.client);

  Future<List<Map<String, dynamic>>> fetchReportes() async {
    const query = r'''
      query {
        users {
          id
          name
          email
        }
      }
    ''';

    final result = await client.query(QueryOptions(document: gql(query)));

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    final data = result.data?['users'] as List;
    return data.map((u) => {
      'id': u['id'],
      'name': u['name'],
      'email': u['email'],
    }).toList();
  }
}
