import 'package:cloud_firestore/cloud_firestore.dart';

FirebaseFirestore db = FirebaseFirestore.instance;

Future<List> getMovies() async {
  List movies = [];
  CollectionReference moviesDb = db.collection('movies'); 
  
  QuerySnapshot querySnapshot = await moviesDb.get();
  for (var doc in querySnapshot.docs) {
    movies.add({
      'id': doc.id,
      ...doc.data() as Map<String, dynamic>,
    });
  }

  return movies;
}

Future<void> addMovie(Map<String, dynamic> movie) async {
    await FirebaseFirestore.instance.collection('movies').add(movie);
}

Future<void> updateMovie(String id, Map<String, dynamic> movie) async {
  await FirebaseFirestore.instance.collection('movies').doc(id).update(movie);
}

Future<void> deleteMovie(String id) async {
  await FirebaseFirestore.instance.collection('movies').doc(id).delete();
}
