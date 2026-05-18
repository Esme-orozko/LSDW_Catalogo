import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> getMovie() async {
  final random = Random();
  final movies = [
    'Inception',
    'Interstellar',
    'The Matrix',
    'The Dark Knight',
    'Fight Club',
    'Forrest Gump',
    'Pulp Fiction',
    'Avengers',
    'Gladiator',
    'Titanic'
  ];
  final randomTitle = movies[random.nextInt(movies.length)];
  final url = Uri.parse('http://www.omdbapi.com/?t=$randomTitle&apikey=f0530e73');
  final response = await http.get(url);
  final data = jsonDecode(response.body);
  
  return data;
}

class ApiMovies extends StatefulWidget {
  const ApiMovies({super.key});

  @override
  State<ApiMovies> createState() => _ApiMoviesState();
}

class _ApiMoviesState extends State<ApiMovies> {
  late Future<Map<String, dynamic>> movie;

  @override
  void initState() {
    super.initState();
    movie = getMovie();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 111, 5, 5),
        title: const Text(
          'Recomendación del día',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: movie,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data!;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    data['Poster'],
                    height: 300,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    data['Title'] ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text("Estreno: ${data['Year']}",
                  style: const TextStyle(
                      color: Colors.white,
                    ),),
                  const SizedBox(height: 10),
                  Text("Calificacion IMDB: ${data['imdbRating']}",
                  style: const TextStyle(
                      color: Colors.white,
                    ),),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}