import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/data/avatar.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear y añadir elementos y estilos de un personaje.
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles.
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje.
[X] TODO: Actualizar contador situado en la parte superior derecha.
[X] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos.
[X] TODO: Mostrar el boton para pasar a la siguiente pantalla.
[X] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll.
[X] TODO: Mi código es legible y está bien comentando.
 */

class OponentScreen extends StatefulWidget {
  const OponentScreen({super.key});

  @override
  State<OponentScreen> createState() => _OponentScreen();
}

class _OponentScreen extends State<OponentScreen> {
  /*
   Creo una variable que definira cuantos oponentes selecciono el usuario y
   un verificador de que los selecciono todos
   */
  int oponentsSelected = 0;

  bool allOponentsSelected = false;

  /*
   Creo un mapa con los avatares configurados segun la clase data_avatar y un
   booleano que dira si se seleccionaron o no
   */
  Map<Avatar, bool> avatarData = {
    for (var data in DataAvatar.rawData) (() {
      var avatar = Avatar();
      avatar.id = data["id"];
      avatar.firstName = data["first_name"];
      avatar.lastName = data["last_name"];
      avatar.age = data["age"];
      avatar.jobTitle = data["job_title"];
      avatar.image = "avatar_${data["job_title"]}.png";

      return avatar;
      }) () : false,
  };

  @override
  Widget build(BuildContext context) {
    /*
    Recogo los parametros de la anterior pantalla. La lista tiene los elementos:
    Posicion 0: name,
    Posicion 1: lastName
    Posicion 2: age
    Posicion 3: numOponents
    Posicion 4: idSelected
    Posicion 5: avatarURL
     */
    List<dynamic> userData = ModalRoute.of(context)!.settings.arguments as List<dynamic>;

    /*
    Creo las variables de cuantos oponentes habra (definida en el slider de la
    2a pantalla) y el id del avatar del usuario para descartarlo de la lista
    de oponentes
     */
    int numOponents = userData[3];
    int idAvatarPlayer = userData[4];

    // Busco y elimino el avatar que tenga el id del avatar del usuario
    avatarData.removeWhere((key, value) => key.id == idAvatarPlayer);

    /*
    Establezco la variabble de si el usuario ha seleccionado todos los oponentes
    o no dependiendo de la variable que guarda los oponentes seleccionados y la
    del slider (numOponents
     */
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
            /*
            Creare 2 expandeds, en 1 ira la lista de oponentes, y el otro, que
            inicialmente esta inhabilitado y se habilitara cuando el usuario
            escoga a todos los oponentes, contendra el aviso de que ya
            se seleccionaron todos los oponentes y el texto que llevara a la
            siguiente pantalla
             */
            Expanded(flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 300,
                    margin: EdgeInsets.fromLTRB(5, 0, 0, 0),

                    child: ListView(
                      // Establezco la direccion del scroll
                      scrollDirection: Axis.horizontal,

                      //Lista con datos
                      children: List.generate(avatarData.length, (index) {
                        // Variables temporales con los datos del mapa
                        int id = avatarData.keys.toList()[index].id!;
                        String firstName = avatarData.keys.toList()[index].firstName!;
                        String lastName = avatarData.keys.toList()[index].lastName!;
                        int age = avatarData.keys.toList()[index].age!;
                        String job = avatarData.keys.toList()[index].jobTitle!;
                        bool selected = avatarData.values.toList()[index];

                        return GestureDetector(
                          /*
                          si el usuario da un toque y no se alcanzo el maximo
                          de oponentes, la tarjeta del oponente clicado pasara
                          a seleccionada (true) y se sumara al contador de
                          oponentes seleccionados
                           */
                          onTap: () {
                            setState(() {
                              if (oponentsSelected < numOponents) {
                                avatarData.forEach((key, value) {
                                  if (key.id == id && avatarData[key] == false) {
                                    avatarData[key] = true;
                                    oponentsSelected++;
                                  }
                                });
                              }
                            });
                          },

                          /*
                           Si hace doble toque y hay algun oponente seleccionado
                           se deselecciona el avatar y se resta del contador
                           */
                          onDoubleTap: () {
                            setState(() {
                              if (oponentsSelected > 0) {
                                avatarData.forEach((key, value) {
                                  if (key.id == id && avatarData[key] == true) {
                                    avatarData[key] = false;
                                    oponentsSelected--;
                                  }
                                });
                              }
                            });
                          },

                          /* Crea el contenedor con el avatar, su tamaño, datos
                          y margenes
                           */
                          child: Container(
                            width: 302,

                            margin: EdgeInsets.fromLTRB(0, 0, 5, 0),
                            // Pongo un color segun si se selecciono o no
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
                                        lastName,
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

            /*
             Aqui iran el aviso de que se seleccionaron todos los oponentes y el
             texto que llevara a la siguiente pagina
             */
            Expanded(
              child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      /*
                      La columna existe, pero no mostrara su contenido hasta que
                      se hayan seleccionado todos los oponentes
                       */
                      children: allOponentsSelected ? [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              /*
                              Cuando pulse el texto para pasar a la siguiente
                              pagina, borrara el id del avatar de usuario y
                              el numero de oponentes a elegir ya que no es
                              necesario y paso a la siguiente pantalla con la
                              lista
                               */
                              userData.removeAt(4);
                              userData.removeAt(3);
                              Navigator.pushNamed(context, "/Game",
                              arguments: userData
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

                        // Aviso de que se seleccionaron todos los oponentes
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
