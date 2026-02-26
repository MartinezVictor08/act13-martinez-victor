import 'package:flutter/material.dart';
// Importación de tus pantallas
import 'registro/iniciar.dart';
import 'registro/registrarse.dart';
import 'registro/inicio.dart';

void main() {
  runApp(const SmileApp());
}

class SmileApp extends StatelessWidget {
  const SmileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smile App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // --- SECCIÓN DE RUTAS ---
      initialRoute: '/home',
      routes: {
        '/login': (context) => const IniciarSesion(),
        '/registro': (context) => const RegistroScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}