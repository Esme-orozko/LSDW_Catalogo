import 'package:flutter/material.dart';
import 'package:app_catalogo/services/firebase_services.dart';

class EditMovie extends StatefulWidget {
  const EditMovie({super.key});

  @override
  State<EditMovie> createState() => _AddMovieState();
}

class _AddMovieState extends State<EditMovie> {
  TextEditingController tituloController = TextEditingController(text: "");
  TextEditingController sinopsisController = TextEditingController(text: "");
  TextEditingController generoController = TextEditingController(text: "");
  TextEditingController directorController = TextEditingController(text: "");
  TextEditingController imagenController = TextEditingController(text: "");
  TextEditingController estrenoController = TextEditingController(text: "");

  final _formKey = GlobalKey<FormState>();

  String titulo = '';
  String estreno = '';
  String genero = '';
  String imagen= '';
  String sinopsis = '';
  String director = '';

  @override
  Widget build(BuildContext context) {
    final movie = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    tituloController = TextEditingController(text: movie['titulo']);
    sinopsisController = TextEditingController(text: movie['sinopsis']);
    generoController = TextEditingController(text: movie['genero']);
    directorController = TextEditingController(text: movie['director']);
    imagenController = TextEditingController(text: movie['imagen']);
    estrenoController = TextEditingController(text: movie['estreno']);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 111, 5, 5),
        title: const Text(
          'Rincón del cine',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
                top: 30,
                left: 10,
                right: 10,
              ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  "Edita la película",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0)
                      )
               ),
               const SizedBox(height: 25.0),
              TextFormField(
                controller: tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder()),
                validator: (value) {
                if (value!.isEmpty) {
                  return 'Por favor introduce el titulo';
                }
              return null;
                },
                onSaved: (value) {
                  titulo= value!;
                }
              ),
              const SizedBox(height: 25.0),

              TextFormField(
                controller: estrenoController,
                decoration: const InputDecoration(
                  labelText: 'Año de estreno',
                  border: OutlineInputBorder()),
                validator: (value) {
                if (value!.isEmpty) {
                  return 'Por favor introduce el año de estreno de la película';
                }
                final year = int.tryParse(value);
                  if (year == null) return 'Debe ser un número';
              return null;
                },
                onSaved: (value) {
                  estreno = value!;
                }
              ),
              const SizedBox(height: 25.0),

              TextFormField(
                controller: directorController,
                decoration: const InputDecoration(
                  labelText: 'Director',
                  border: OutlineInputBorder()),
                validator: (value) {
                if (value!.isEmpty) {
                  return 'Por favor introduce el director';
                }
              return null;
                },
                onSaved: (value) {
                  director = value!;
                }
              ),
              const SizedBox(height: 25.0),

              TextFormField(
                controller: generoController,
                decoration: const InputDecoration(
                  labelText: 'Genero',
                  border: OutlineInputBorder()),
                validator: (value) {
                if (value!.isEmpty) {
                  return 'Por favor introduce el genero';
                }
              return null;
                },
                onSaved: (value) {
                  genero = value!;
                }
              ),
              const SizedBox(height: 25.0),

              TextFormField(
                controller: imagenController,
                decoration: const InputDecoration(
                  labelText: 'Imagen',
                  border: OutlineInputBorder()),
                validator: (value) {
                if (value!.isEmpty) {
                  return 'Por favor introduce el link de la imagen';
                }
                final regex = RegExp(r'\.(png|jpg|jpeg|gif|webp)$', caseSensitive: false);
                if (!regex.hasMatch(value)) {
                  return 'Debe ser una imagen válida (.png, .jpg, etc)';
                }
              return null;
                },
                onSaved: (value) {
                  imagen = value!;
                }
              ),
              const SizedBox(height: 25.0),

              TextFormField(
                controller: sinopsisController,
                decoration: const InputDecoration(
                  labelText: 'Sinopsis',
                  border: OutlineInputBorder()),
                validator: (value) {
                if (value!.isEmpty) {
                  return 'Por favor introduce la sinopsis';
                }
              return null;
                },
                onSaved: (value) {
                  sinopsis = value!;
                }
              ),
              const SizedBox(height: 25.0),

              ElevatedButton(
                onPressed: () async {
                if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    final updatedMovie = {
                      'titulo': titulo,
                      'estreno': estreno,
                      'genero': genero,
                      'director': director,
                      'imagen': imagen,
                      'sinopsis' : sinopsis
                    };
                    await updateMovie(movie['id'],updatedMovie);

                    if (!context.mounted) return;
                    Navigator.pop(context, true);
              }}, child: Text("Guardar"))
            ],
          ),
        ),
      ),
    );
  }
}