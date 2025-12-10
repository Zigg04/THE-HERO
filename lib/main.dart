import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/providers_scope.dart';
import 'core/firebase/firebase_config.dart';

void main() async {
  // Asegurar que los bindings de Flutter estén inicializados
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar Firebase antes de correr la app
  await FirebaseConfig.initialize();

  runApp(
    const AppProviderScope(
      child: App(),
    ),
  );
}
