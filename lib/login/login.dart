import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  bool passwordVisible=false; 
  late String email, password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 111, 5, 5),
        title: const Text(
          'Rincón del cine',
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(17.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text(
                'Inicio de sesión',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 28.0),
              Text(
                  "Correo Electrónico",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0)
                      )
                  ),
              const SizedBox(height: 15.0),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Correo Electrónico',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Por favor introduce tu correo';
                  }
                  final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  if (!regex.hasMatch(value)) {
                    return 'Por favor introduce correctamente tu correo';
                  }
                  return null;
                },
                onSaved: (value) {
                  email= value!;
                },
              ),
              const SizedBox(height: 45.0),

              Text(
                  "Contraseña",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0)
                      )
                  ),
              const SizedBox(height: 15.0),
              TextFormField(
                 obscureText: passwordVisible,
                 decoration: InputDecoration(
                   border: OutlineInputBorder(),
                   labelText: "Contraseña", 
                   suffixIcon: IconButton(
                     icon: Icon(passwordVisible
                         ? Icons.visibility
                         : Icons.visibility_off),
                     onPressed: () {
                       setState(
                         () {
                           passwordVisible = !passwordVisible;
                         },
                       );
                     },
                   ),
                   alignLabelWithHint: false,
                 ),
                 validator: (value) {
                  if (value!.isEmpty) {
                    return 'Por favor introduce tu contraseña';
                  }
                  return null;
                },
                onSaved: (value) {
                  password= value!;
                },
                 keyboardType: TextInputType.visiblePassword,
                 textInputAction: TextInputAction.done,
               ),
              const SizedBox(height: 20.0),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 111, 5, 5),
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                String message = '';
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    try {
                      await FirebaseAuth.instance.signInWithEmailAndPassword(
                        email: email,
                        password: password,
                      );
                      if (!context.mounted) return;
                      Navigator.pushReplacementNamed(context, '/home');

                    } on FirebaseAuthException catch (e) {
                      if (e.code == 'invalid-login-credentials') {
                        message = 'Información invalida';
                      } else {
                        message = e.code;
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(message)),
                      );
                    }
                  }
                },
                child: const Text('Enviar'),
              ),
              const SizedBox(height: 25.0),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/crear_usuario');
                  },
                  child: const Text(
                    '¿Aun no tienes una cuenta? Registrate',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}