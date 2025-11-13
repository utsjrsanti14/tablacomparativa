import 'package:flutter/material.dart';
import 'screens/tabla.dart'; // 👈 ruta correcta a tu archivo tabla.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // quita el letrero "DEBUG"
      title: 'Comparativa de Motores de Juego',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TablaMotores(), // 👈 asegúrate que la clase dentro de tabla.dart se llama así
    );
  }
}
