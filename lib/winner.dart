import 'package:flutter/material.dart';

class Winner extends StatelessWidget {
  const Winner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    /*
  Creo 3 variables:
  - La vida (intentos) del jugador
  - El cursor de las filas
  - comprobante de si perdio
   */
    List<dynamic> userData = ModalRoute.of(context)?.settings.arguments as List<dynamic>;

    // Guardo los datos del jugador en variables
    String userName = userData[0];
    String userLastName = userData[1];
    int userAge = userData[2];
    String avatarURL = userData[3];
    return Scaffold(
      appBar: AppBar(
        // Titulo centrado del appBar con su color y estilo
        title: Center(
          child: Text(
            "Winner",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),

        // color de fondo del AppBar
        backgroundColor: Color.fromRGBO(176, 32, 77, 10),
      ),

      // Color de Fondo
      backgroundColor: Colors.grey[300],

      /*
       Imprimo los datos del jugador en pantalla mediante los widgets
       correspondientes
       */
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(avatarURL, height: 128, width: 128),
          Text("You Won!!!", style: TextStyle(color: Colors.yellow, fontSize: 50, fontWeight: FontWeight.bold)),
          Text("Name: $userName", style: TextStyle(color: Colors.yellow, fontSize: 20)),
          Text("Name: $userLastName", style: TextStyle(color: Colors.yellow, fontSize: 20)),
          Text("Name: $userAge", style: TextStyle(color: Colors.yellow, fontSize: 20)),
        ],
      )),
    );
  }
}
