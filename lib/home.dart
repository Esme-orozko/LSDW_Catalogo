import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 111, 5, 5),
        title: Text('Rincón del cine',  
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ), 
        automaticallyImplyLeading: false,
      ),
      body: Text(
                  "¡Bienvenido!",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      )
                  ),
    );
  }
}