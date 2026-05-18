import 'package:app_catalogo/pages/add_movie.dart';
import 'package:app_catalogo/pages/admin.dart';
import 'package:app_catalogo/pages/edit_movie.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'pages/home.dart';
import 'login/crear_usuario.dart';
import 'login/inicio.dart';
import 'login/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const Inicio(),
        '/home': (context) => const Home(),
        '/login': (context) => const Login(),
        '/crear_usuario': (context) => const Crear(),
        '/add': (context) => const AddMovie(),
        '/edit': (context) => const EditMovie(),
        '/configuracion': (context) => const Admin(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}