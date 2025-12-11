import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
import 'package:flutter_lorem/flutter_lorem.dart';

/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras.
[X] TODO: El botón aparece cuando el usuario lee el contenido completo del texto.
[X] TODO: Funcionalidad del slider.
[X] TODO: Mi código es legible y está bien comentando.
 */

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreen();
}

class _TermsConditionsScreen extends State<TermsConditionsScreen> {
  // Controlador del Scrollable y contador de Oponentes
  final _scrollController = ScrollController();
  int numOponents = 1;

  // Texto del Terminos y Condiciones
  final loremText = lorem(paragraphs: 3, words: 1000);

  // Aqui creo la variable que decidira si el boton del appBar aparece o no
  bool iconAppBarEnabled = false;

  @override
  /*
   Preparo el listener con este metodo para cuando se cree el scrollable al
   cargar el programa
   */
  void initState() {
    super.initState();
    /*
     Hago un listener que reaccione cada vez que el usuario use el Scroll del
     texto y paso a true la variable del boton si esta al final del scroll, es
     decir, si el controlador esta en un extremo (atEdge) y la posicion en
     pixeles no es el principio (0)
     */
    _scrollController.addListener(() {
      setState(() {
        if (_scrollController.position.atEdge &&
            _scrollController.position.pixels != 0) {
          iconAppBarEnabled = true;
        }
      });
    });
  }

  // Destruyo el controlador cuando sale de la pantalla
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /*
    Recogo los parametros de la anterior pantalla. La lista tiene los elementos:
    Posicion 0: name,
    Posicion 1: lastName
    Posicion 2: age
     */
    List<dynamic> userData = ModalRoute.of(context)!.settings.arguments as List<dynamic>;

    return Scaffold(
      appBar: AppBar(
        // Titulo centrado del appBar con su color y estilo
        title: Center(
          child: Text(
            "Terminos y Condiciones",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),

        // color de fondo del AppBar
        backgroundColor: Color.fromRGBO(176, 32, 77, 10),

        /*
        Aqui creo el boton en funcion de si el booleano que cree es true o no,
        es decir, si el usuario scrolleo hacia el final o no
         */
        actions: iconAppBarEnabled
            ? <Widget>[
                IconButton(
                  onPressed: () {
                    setState(() {
                      /*
                      Añado el numero de oponentes a la lista de datos
                      del usuario y lo envio a la siguiente pantalla
                       */
                      userData.add(numOponents);
                      Navigator.pushNamed(
                        context,
                        "/Select_Avatar",
                        arguments: userData
                      );
                    });
                  },
                  icon: Icon(Icons.gamepad, color: Color.fromRGBO(239, 56, 103, 10)),
                ),
              ]
            : [],
      ),

      // Color de Fondo
      backgroundColor: Colors.grey[300],

      // Creo en el cuerpo una columna centrada con los widgets
      body: Center(
        child: Column(
          children: [
            // 2 expandeds de los widgets para que ocupen partes proporcionales
            Expanded(
              // Este ocupara 3 veces mas que el segundo
              flex: 3,
              /*
               Creo el scrollable con el controlador que identificara si llega
               al final o no
               */
              child: SingleChildScrollView(
                controller: _scrollController,

                /*
                 añado el texto, que el principio estara con un margen superior
                 con respegto al appBar, y tiene margenes laterales.
                 El texto contiene un texto de 10 parrafos y 1000 lineas del
                 paquete flutter_lorem
                 */
                child: Container(
                  margin: EdgeInsets.fromLTRB(50, 20, 50, 0),
                  child: Text(loremText)
                  ),
                ),
              ),

            // 2º Expanded con la barra que definira el numero de oponentes
            Expanded(
              /*
               le asigno el valor inicial, que es la variable de los oponentes,
               que al principio es 1, y se cambiara conforme mueva la barra
               */
              child: Container(
                margin: EdgeInsets.fromLTRB(50, 0, 50, 0),
                child: Row(
                  children: [
                    Icon(Icons.people),

                    Expanded(
                      child: Slider(
                        value: numOponents.roundToDouble(),
                        // Le doy un valor minimo y maximo a la barra
                        min: 1,
                        max: DataAvatar.rawData.length.roundToDouble() - 1,

                        /*
                        Doy color a la parte de la barra rellena, al puntero y a la
                        parte de la barra no rellena
                         */
                        activeColor: Color.fromRGBO(14, 83, 98, 10),
                        thumbColor: Color.fromRGBO(176, 32, 77, 10),
                        inactiveColor: Color.fromRGBO(176, 32, 77, 10),

                        /*
                         Se divide en tantas secciones como datos de la clase
                         data_avatar haya - 1 que es porque tambien cuenta el propio
                         jugador, asi no hay mas jugadores que datos en la clase
                         */
                        divisions: DataAvatar.rawData.length - 1,

                        // Muestro el valor que tiene el puntero de la barra al moverlo
                        label: numOponents.toString(),

                        // Aqui cambio el valor de los oponentes segun el puntero
                        onChanged: (value) {
                          setState(() {
                            numOponents = value.round();
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
