import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear y añadir elementos y estilos de un personaje. 
[] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[] TODO: Actualizar contador situado en la parte superior derecha. 
[] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos. 
[] TODO: Mostrar el boton para pasar a la siguiente pantalla. 
[] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll. 
[] TODO: Mi código es legible y está bien comentando.
 */

class OponentScreen extends StatefulWidget {
  const OponentScreen({super.key});

  @override
  State<OponentScreen> createState() => _OponentScreen();
}

class _OponentScreen extends State<OponentScreen> {
  int numOponents = 4;
  int oponentsSelected = 0;

  bool allOponentsSelected = false;

  int idAvatarPlayer = 1;

  Map<Map<String, dynamic>, bool> avatarData = {
    for (int i = 0; i < DataAvatar.rawData.length; i++)
      DataAvatar.rawData[i]: false,
  };

  @override
  Widget build(BuildContext context) {
    //List<dynamic> userData = ModalRoute.of(context)?.settings.arguments as List<dynamic>;

    avatarData.removeWhere((key, value) => key["id"] == idAvatarPlayer);

    if (oponentsSelected == numOponents) {
      allOponentsSelected = true;
    } else {
      allOponentsSelected = false;
    }

    return Scaffold(
      appBar: AppBar(
        // Titulo centrado del appBar con su color y estilo
        title: Center(
          child: Text(
            "Choose Your Avatar",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),

        // color de fondo del AppBar
        backgroundColor: Color.fromRGBO(176, 32, 77, 10),

        // Contador de oponentes seleccionador
        actions: <Widget>[
          Container(
            margin: EdgeInsets.fromLTRB(0, 0, 10, 0),
            child: Text(
              "$oponentsSelected/$numOponents",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),

      // Color de Fondo
      backgroundColor: Colors.grey[300],

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 300,
                    margin: EdgeInsets.fromLTRB(5, 0, 0, 0),

                    child: ListView(
                      scrollDirection: Axis.horizontal,

                      children: List.generate(avatarData.length, (index) {
                        int id = avatarData.keys.toList()[index]["id"];
                        String firstName = avatarData.keys
                            .toList()[index]["first_name"];
                        String latsName = avatarData.keys
                            .toList()[index]["last_name"];
                        int age = avatarData.keys.toList()[index]["age"];
                        String job = avatarData.keys.toList()[index]["job_title"];
                        bool selected = avatarData.values.toList()[index];

                        return GestureDetector(
                          /*
                      Si hace toque largo, deselecciono todos en la lista, por si hay
                      algun seleccionado, y selecciono (true) el que toque buscandolo
                      por la id temporal guardada
                       */
                          onTap: () {
                            setState(() {
                              if (oponentsSelected < numOponents) {
                                avatarData.forEach((key, value) {
                                  if (key["id"] == id && avatarData[key] == false) {
                                    avatarData[key] = true;
                                    selected = true;
                                    oponentsSelected++;
                                  }
                                });
                              }
                            });
                          },

                          // Si hace doble toque, se deselecciona el avatar
                          onDoubleTap: () {
                            setState(() {
                              if (oponentsSelected > 0) {
                                avatarData.forEach((key, value) {
                                  if (key["id"] == id && avatarData[key] == true) {
                                    avatarData[key] = false;
                                    selected = false;
                                    oponentsSelected--;
                                  }
                                });
                              }
                            });
                          },

                          // Crea el contenedor con el avatar, su tamaño y margenes
                          child: Container(
                            width: 302,

                            margin: EdgeInsets.fromLTRB(0, 0, 5, 0),
                            color: selected
                                ? Color.fromRGBO(176, 32, 77, 10)
                                : Color.fromRGBO(14, 83, 98, 10),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Center(
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.fromLTRB(0, 5, 0, 0),
                                        child: Text(
                                          "I'm $firstName",
                                          style: TextStyle(
                                            color: Colors.grey[300],
                                            fontWeight: FontWeight.bold,
                                            fontSize: 30,
                                          ),
                                        ),
                                      ),

                                      Text(
                                        latsName,
                                        style: TextStyle(
                                          color: Colors.teal[500],
                                          fontSize: 40,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Row(
                                  children: [
                                    Image.asset(
                                      "avatars/avatar_$id.png",
                                      height: 160,
                                      width: 160,
                                    ),

                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: EdgeInsets.fromLTRB(0, 100, 5, 0),
                                          child: Text(
                                            job,
                                            style: TextStyle(
                                              color: Colors.grey[300],
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),

                                        Container(
                                          margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
                                          child: Text(
                                            age.toString(),
                                            style: TextStyle(
                                              color: Colors.grey[300],
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: allOponentsSelected ? [

                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.pushNamed(context, "/Game",
                              //arguments: userData
                              );
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                            child: Text(
                              "Here we go!!!",
                              style: TextStyle(fontSize: 20, color: Colors.lightBlueAccent),
                            ),
                          ),
                        ),

                        Container(
                          height: 40,
                          color: Colors.red,
                          child: Center(
                            child: Text(
                              "Maximo de Oponentes Seleccionados",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ] : [],
                    ),
            )
          ],
        ),
      ),
    );
  }
}
