import 'package:flutter/material.dart';
import 'asistencia_screen.dart';
import 'notas_screen.dart';
import 'reportes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final Map<String, dynamic> profesor = {
    "id": 1,
    "name": "Leanne Graham",
    "email": "Sincere@april.biz",
  };

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      AsistenciaScreen(currentUser: profesor),
      NotasScreen(currentUser: profesor),
      ReportesScreen(),
    ];
  }

  void _onTap(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Universidad App")),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.check_box), label: "Asistencia"),
          BottomNavigationBarItem(icon: Icon(Icons.note), label: "Notas"),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: "Reportes"),
        ],
      ),
    );
  }
}
