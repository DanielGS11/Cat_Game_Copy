import 'dart:math';

import 'package:flutter/material.dart';
/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear el layout correspondiente para mostrar todos los elementos que se observan sin funcionalidad.
[X] TODO: Añadir funcionalidad para que un cristal por fila sea fragil o resistente.
[X] TODO: Actualizar el foco y resaltar la siguiente fila a saltar.
[X] TODO: Calcular el número de intentos.
[X] TODO: Actualizar el número de intentos según vayamos errando.
[X] TODO: Mostrar mensaje cuando perdemos.
[X] TODO: Navegar a la pantalla winner.dart si ganamos.
[X] TODO: Mi código es legible y está bien comentando.
 */

class GlassGameScreen extends StatefulWidget {
  const GlassGameScreen({super.key});

  @override
  State<GlassGameScreen> createState() => _GlassGameScreen();
}

class _GlassGameScreen extends State<GlassGameScreen> {
  /*
  Creo 3 variables:
  - La vida (intentos) del jugador
  - El cursor de las filas
  - comprobante de si perdio
   */
  int playerHealth = 5;
  int cursorFila = 0;
  bool lost = false;

  /*
   Y creo 2 listas, una contiene un numero de 0 a 1 que definira si la casilla
   de la izquierda (0) o derecha (1) es fragil; y la otra lista contiene
   comprobantes de si se piso dicha casilla fragil
   */
  List<int> casillasFragilesPorFila = List.generate(8, (_) => Random().nextInt(2));
  List<bool> casillasFragilesPisadas = List.generate(8, (_) => false);

  @override
  Widget build(BuildContext context) {
    /*
    Recogo los parametros de la anterior pantalla. La lista tiene los elementos:
    Posicion 0: name,
    Posicion 1: lastName
    Posicion 2: age
    Posicion 3: avatarURL
     */
    List<dynamic> userData = ModalRoute.of(context)?.settings.arguments as List<dynamic>;

    // Guardo el avatar del usuario
    String avatarURL = userData[3];
    return Scaffold(
      appBar: AppBar(
        // Titulo centrado del appBar con su color y estilo
        title: Center(
          child: Text(
            "Glass Tile Games",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),

        // color de fondo del AppBar
        backgroundColor: Color.fromRGBO(176, 32, 77, 10),
      ),

      // Color de Fondo
      backgroundColor: Colors.grey[300],

      body: Center(
        child: Column(
          children: [
            // Creo las filas y sus casillas para el juego
            Expanded(
              child: Container(
                margin: EdgeInsets.fromLTRB(50, 10, 50, 10),
                child: Column(
                  children: List.generate(8, (index) {
                    return Expanded(
                      child: Row(
                        children: [
                          /*
                          Cada fila tiene casillas que, al pulsar, comprobaran
                          si son la fragil o no y restaran (si es fragil) la
                          vida (intentos) del jugador o avanzara a la siquiente
                          fila
                           */
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  /*
                                  Compruebo que el cursor sea el mismo que el
                                  indice (el usuario puede intentar pulsar la
                                  ultima fila sin estar en ella) y que el
                                  usuario tenga vida
                                   */
                                  if (cursorFila == index  && playerHealth != 0) {
                                    /*
                                    Compruebo, en funcion del numero generado
                                    en la posicion de la lista correspondiente
                                    al indice de la fila, si esta casilla es la
                                    fragil, si lo es, resta vida al jugador y
                                    vuelve el cursor al inicio (0)
                                     */
                                    if (casillasFragilesPorFila[index] == 0) {
                                      playerHealth--;
                                      cursorFila = 0;

                                      /*
                                      Tambien marca como pisada la casilla en
                                      su posicion de la lista de la fila
                                      correspondiente
                                       */
                                      casillasFragilesPisadas[index] = true;
                                    } else {
                                      /*
                                      Si la casilla pisada no es la mala,
                                      avanza a la siguiente
                                       */
                                      cursorFila++;
                                    }

                                    /*
                                    Comprobantes de:
                                    - Si el jugador piso una casilla fragil y se
                                    quedo sin vida, habilita el mensaje de "has
                                    perdido encima de su icono

                                    - Si por el contrario, el personaje llega al
                                    final, navega hasta la pantalla del ganador
                                     */
                                    if (playerHealth == 0) {
                                      lost = true;
                                      return;
                                    }
                                    if (cursorFila == 8) {
                                      Navigator.pushNamed(context, "/Winner", arguments: userData);
                                      return;
                                    }
                                  }
                                });
                              },

                              child: Container(
                                margin: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border: BoxBorder.all(
                                    /*
                                    El color del borde cambiara de color cuando
                                    el cursor este en su fila, para informar al
                                    jugador
                                     */
                                    color: (cursorFila == index) ? Colors.redAccent : Colors.black,
                                    width: 2,
                                  ),

                                  /*
                                  El color del contenedor cambiara si es una
                                  casilla fragil y se piso
                                   */
                                  color:
                                      (casillasFragilesPisadas[index] &&
                                          casillasFragilesPorFila[index] == 0)
                                      ? Colors.grey[200]
                                      : Colors.grey[500],
                                ),
                              ),
                            ),
                          ),

                          /*
                          El siguiente contenedor (el de la derecha) se
                          construye igual que el primero (izquierda) pero este
                          comprueba si el numero generado en su posicion de la
                          lista es 1, por lo que este seria la casilla fragil
                           */
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (cursorFila == index && playerHealth != 0) {
                                    if (casillasFragilesPorFila[index] == 1) {
                                      playerHealth--;
                                      cursorFila = 0;
                                      casillasFragilesPisadas[index] = true;
                                    } else {
                                      cursorFila++;
                                    }

                                    if (playerHealth == 0) {
                                      lost = true;
                                      return;
                                    }
                                    if (cursorFila == 8) {
                                      Navigator.pushNamed(context, "/Winner", arguments: userData);
                                      return;
                                    }
                                  }
                                });
                              },

                              child: Container(
                                margin: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border: BoxBorder.all(
                                    color: (cursorFila == index) ? Colors.redAccent : Colors.black,
                                    width: 2,
                                  ),
                                  color:
                                      (casillasFragilesPisadas[index] &&
                                          casillasFragilesPorFila[index] == 1)
                                      ? Colors.grey[200]
                                      : Colors.grey[500],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
            /*
            NOTA: Tengo que comprobar que tanto la casilla fragil este pisada
            como que el contenedor es la casilla fragil, ya que si no, el
            contenedor de la casilla resistente tambien cambiara de color
             */

            /*
            Aqui figuraran el mensaje de "you lost" (Has perdido), que solo
            estara visible si la variable que comprueba la vida del jugador pasa
            a true (si la vida (intentos) del jugador pasa a 0). Tambien estaran
            el avatar del jugador y la vida que le queda
             */
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(lost ? "You Lost" : "", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),

                Row(
                  children: [
                    Image.asset(avatarURL, height: 32),

                    Text(
                      playerHealth.toString(),
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
