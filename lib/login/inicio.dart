import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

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
      body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/Background2.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Text(
                  "¡Bienvenidos!",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                      )
                  ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("Para todo fan de la cinematografia, tu proxima película favorita te esta esperando.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 20,
                      color: Colors.white
                    ),
                ),
                ),
              ],
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              label: Text('Iniciar sesión'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/crear_usuario');
              },
              label: Text('Registrarse'),
            ),
          ],
        )
      ),
    );
  }
}