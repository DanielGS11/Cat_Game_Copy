import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear y añadir elementos y estilos de un personaje.
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles.
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje.
[] TODO: Mostrar el mensaje cuando se selecciona un personaje. 
[X] TODO: Funcionalidad del botón de la parte superior derecha.
[X] TODO: Mi código es legible y está bien comentando.
 */

class AvatarScreen extends StatefulWidget {
  const AvatarScreen({super.key});

  @override
  State<AvatarScreen> createState() => _AvatarScreen();
}

class _AvatarScreen extends State<AvatarScreen> {
  /*
   Recogo los id de todos los avatares y creo un mapa donde seleccionar el
   avatar, el id recogido sirve para identificar el numero del avatar
   */
  Map<int, bool> avatarSelection = {
    for (int i = 0; i < DataAvatar.rawData.length; i++)
      DataAvatar.rawData[i]["id"]: false,
  };

  @override
  Widget build(BuildContext context) {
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

        // Boton para navegar a la siguiente pantalla
        actions: <Widget>[
          IconButton(
            onPressed: () {
              setState(() {
                // Compruebo que haya algun avatar seleccionado
                if (avatarSelection.values.any((a) => a == true)) {
                  /*
                  Guardo la id del avatar seleccionado y añado el avatar y el id
                  a la lista de dato del usuario y lo envio a la siguiente
                  pantalla
                */
                  int idSelected = avatarSelection.entries.firstWhere((entry) => entry.value == true).key;
                  Image avatar = Image.asset("avatars/avatar_$idSelected.png");
                  //userData.add(idSelected);
                  //userData.add(avatar);
                  Navigator.pushNamed(
                    context,
                    "/Oponents",
                    //arguments: userData
                  );
                }
              });
            },
            icon: Icon(Icons.sports_mma, size: 35, color: Colors.white),
          ),
        ],
      ),

      // Color de Fondo
      backgroundColor: Colors.grey[300],

      body: Center(
        // Gridview donde estaran todos los avatares a seleccionar
        child: GridView.count(
          // Proporciono las columnas y espaciado entre elementos
          crossAxisCount: 3,
          mainAxisSpacing: 10,

          /*
           Indico que el gridview sera una lista con tantos elementos como
           datos de avatares haya y creo un indice para recorrer
           */
          children: List.generate(avatarSelection.length, (index) {
            // Guardo el id temporalmente del avatar en el que se pone el indice
            int id = avatarSelection.keys.toList()[index];

            /*
             Creo un Gesture detector para comprobar si el usuario hace doble
             toque o tpque largo
             */
            return GestureDetector(
              /*
              Si hace toque largo, deselecciono todos en la lista, por si hay
              algun seleccionado, y selecciono (true) el que toque buscandolo
              por la id temporal guardada
               */
              onLongPress: () {
                setState(() {
                  avatarSelection.updateAll((id, bool) => bool = false);
                  avatarSelection[id] = true;
                });
              },

              // Si hace doble toque, se deselecciona el avatar
              onDoubleTap: () {
                setState(() {
                  avatarSelection[id] = false;
                });
              },

              // Crea el contenedor con el avatar, su tamaño y margenes
              child: Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(30),
                height: 128,
                width: 128,

                // Forma del contenedor
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // Color en funcion de si se selecciona o no
                  color: avatarSelection[id]!
                      ? Color.fromRGBO(176, 32, 77, 10)
                      : Color.fromRGBO(14, 83, 98, 10),
                ),

                // Imagen, buscada por el id
                child: Image.asset(
                  "avatars/avatar_$id.png",
                  fit: BoxFit.contain,
                  width: 64,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
