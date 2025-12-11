import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Este archivo se creó solo con el configure
import 'screens/home_screen.dart';

void main() async {
  // Aseguramos que el motor gráfico esté listo antes de llamar a código nativo
  WidgetsFlutterBinding.ensureInitialized();

  // Iniciamos Firebase con la configuración que elegiste (Windows/Android/Web)
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Colección Pokémon',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE3350D)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
