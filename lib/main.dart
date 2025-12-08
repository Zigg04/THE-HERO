import 'package:flutter/material.dart';
import 'login_page.dart';
// Importamos los colores desde la fuente centralizada
import 'theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'THE HERO',
      theme: ThemeData(
        // CORRECCIÓN: Usamos la constante primaryOrange de app_colors.dart con el código HEX correcto.
        colorScheme: ColorScheme.fromSeed(seedColor: primaryOrange),
        useMaterial3: true,
      ),
      home: LoginPage(),
    );
  }
}
