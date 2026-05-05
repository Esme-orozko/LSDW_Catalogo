import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Crear extends StatefulWidget {
  const Crear({super.key});

  @override
  State<Crear> createState() => _CrearState();
}

class _CrearState extends State<Crear> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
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
        automaticallyImplyLeading: false,
      ),

      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(17.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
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
                  email = value!;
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
                  password = value!;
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
                      await _firebaseAuth.createUserWithEmailAndPassword(
                        email: email.trim(),
                        password: password.trim(),
                      );

                      if (!context.mounted) return;
                      Navigator.pushReplacementNamed(context, '/home');

                    } on FirebaseAuthException catch (e) {
                      if (e.code == 'weak-password') {
                        message = 'La contraseña es muy debil';
                      } else if (e.code == 'email-already-in-use') {
                        message = 'Ya existe un usuario con ese correo electrónico';
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(message)),
                      );
                    }
                  }
                },
                child: const Text('Enviar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}