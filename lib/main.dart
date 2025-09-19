import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'presentation/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initHiveForFlutter(); // Necesario para cache de GraphQL

  runApp(const MyApp());
}
