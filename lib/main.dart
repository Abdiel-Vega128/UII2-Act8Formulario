import 'package:flutter/material.dart';
import 'inicio.dart';
import 'capturaempleados.dart';
import 'verempleados.dart';

void main() {
  runApp(const StaffManagerApp());
}

class StaffManagerApp extends StatelessWidget {
  const StaffManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestor de Personal',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFFE4002B),
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE4002B),
          secondary: const Color(0xFF006400),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaInicio(),
        '/captura': (context) => const PantallaCaptura(),
        '/ver': (context) => const PantallaVerEmpleados(),
      },
    );
  }
}
