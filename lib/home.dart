import 'package:flutter/material.dart';
/*
[X] TODO: Añadir los elementos para desarrollar la interfaz sin estilos.
[X] TODO: Añadir estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Estilo de los campos de entrada cambian cuando tienen el foco.
[X] TODO: Añadir para el primer campo de entrada la validación. Su valor debe tener entre
    3 y 10 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el segundo campo de entrada la validación. Su valor debe tener entre
    3 y 10 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el tercer campo de entrada la validación. La edad introducida
    debe estar comprendida entre 18 y 100 ambos inclusive. 
    El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir funcionalidad al botón.
[X] TODO: Mi código es legible y está bien comentando.
 */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  // Creo la key de los campos de texto para validarlos
  final _formKey = GlobalKey<FormState>();

  /*
  Variables que cambiaran conforme se rellenen los campos de texto y
  se enviaran a la siguiente pantalla
   */
  String name = "";
  String lastName = "";
  int age = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Color de Fondo
      backgroundColor: Colors.grey[300],
      // Columna Centrada donde se pondran los widgets de la interfaz
      body: Center(
        child: Column(
          children: [
            // Logo
            SizedBox(width: 250, child: Image.asset("images/logo.png")),

            /*
             Contenedor con el Formulario de los campos de texto y su espaciado
             con el logo y los bordes laterales de la pantalla
             */
            Container(
              margin: EdgeInsets.fromLTRB(50, 50, 50, 0),
              child: Form(
                /*
                 Introduzco la clave anteriormente creada y creao una columna
                 donde estaran los 3 campos de texto a validar
                 */
                key: _formKey,
                child: Column(
                  children: [
                  // Nombre
                    Container(
                      margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
                      child: TextFormField(
                        // Asigno el valor que cambiara cuando escriba
                        onChanged: (value) => name = value.toString(),

                        // Asigno su decoracion
                        decoration: InputDecoration(
                          // Aspecto que tendra cuando no tenga el foco
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2.5,
                            ),
                          ),

                          // Aspecto que tendra cuando tenga el foco
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2.5,
                            ),
                          ),

                          /*
                           Aspecto que tendra cuando no tenga el foco y no sea
                           valido
                           */
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.red.shade900,
                              width: 2.5,
                            ),
                          ),

                          /*
                           Margenes internos del contenido, tambien para dar
                           tamaño al propio campo de texto
                           */

                          contentPadding: EdgeInsets.fromLTRB(10, 30, 0, 20),


                          // Etiqueta que tendra el campo y su estilo
                          labelText: "First Name",

                          labelStyle: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        // Aqui validaremos segun los valores que se introduzcan
                        validator: (value) {

                          /*
                           Compruebo que no este vacio ni sea null y que el
                           tamaño de valor sea el correcto, es decir, que tenga
                           entre 3 y 10 caracteres.
                           En caso de que no cumpla, saltara un error de
                           validacion, cambiando el aspecto del campo de texto e
                           imprimiendo debajo de este un mensaje informando
                           al usuario del error
                           */
                          if (value!.isEmpty) {
                            return "Ingrese su Nombre";
                          } else if (value.length < 3 || value.length > 10) {
                            return "Debe tener entre 3 y 10 caracteres";
                          }

                          /*
                           Si todo sale bien, no devuelve nada, en caso de que
                           el campo hubiese estado validado como erroneo, lo
                           quita de erroneo
                           */
                          return null;
                        },
                      ),
                    ),

                    // Apellido
                    Container(
                      margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
                      child: TextFormField(
                        // Valor que cambiara cuando escriba
                        onChanged: (value) => lastName = value.toString(),

                        // Decoracion
                        decoration: InputDecoration(
                          // Decoracion sin ser el foco
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2.5,
                            ),
                          ),

                          // Decoracion al ser el foco
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2.5,
                            ),
                          ),

                          // Decoracion sin ser el foco y no pasar la validacion
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.red.shade900,
                              width: 2.5,
                            ),
                          ),

                          // Margenes del contenido
                          contentPadding: EdgeInsets.fromLTRB(10, 30, 0, 20),

                          // Etiqueta y estilo
                          labelText: "Last Name",
                          labelStyle: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        /*
                         Validacion de que el valor tenga contenido valido y
                         cumpla con la longitud requerida
                         */
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Ingrese sus Apellidos";
                          } else if (value.length < 3 || value.length > 10) {
                            return "Debe tener entre 3 y 10 caracteres";
                          }
                          return null;
                        },
                      ),
                    ),

                    // Edad
                    Container(
                      margin: EdgeInsets.fromLTRB(0, 0, 0, 20),
                      child: TextFormField(
                        /*
                         Asigno el valor que cambiara cuando escriba, que
                         parseare a numero entero y evitare que sea null.
                         Aunque esto ya se comprueba en la validacion
                         */
                        onChanged: (value) => age = int.tryParse(value)!,

                        // Decoracion
                        decoration: InputDecoration(
                          // Sin ser el foco
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2.5,
                            ),
                          ),

                          // Siendo el foco
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2.5,
                            ),
                          ),

                          // Sin ser el foco y fallando la validacion
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.red.shade900,
                              width: 2.5,
                            ),
                          ),

                          // Margenes del contenido
                          contentPadding: EdgeInsets.fromLTRB(10, 30, 0, 20),

                          // Etiqueta y estilo
                          labelText: "Age",
                          labelStyle: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        // El teclado que aparecera sera numerico
                        keyboardType: TextInputType.number,

                        /*
                        Validacion de los datos, primero comprueba que tenga
                        contenido
                         */
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Ingrese su Edad";
                          }

                          /*
                          Si la primera comprobacion sale bien, convierte el
                          dato a numero entero (si es una letra no pasara la
                          validacion tampoco) y comprueba que se comprenda
                          entre 18 y 100 incluidos ambos
                           */
                          int ageValue = int.parse(value);

                          if (ageValue < 18 || ageValue > 100) {
                            return "La edad debe estar comprendida entre 18 y 100 años";
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Boton
            ElevatedButton(
              /*
               Asigno la accion a realizar y que cambie de estado en
               el momento que pulse
               */
              onPressed: () {
                setState(() {
                  // Compruebo la validacion de los campos del formulario
                  if (_formKey.currentState!.validate()) {
                    /*
                     Si sale bien, voy a la siguiente pantalla y paso los datos
                     declarados al principio y configurados en los campos
                     */
                    Navigator.pushNamed(context, '/Terms_Conditions', arguments: [name, lastName, age]);
                  }
                });
              },

              /*
               Estilo y forma del boton, con un tamaño y margen de contenido definido
               y esquinas redondeadas
               */
              style: ElevatedButton.styleFrom(
                fixedSize: Size(75, 40),
                padding: EdgeInsets.fromLTRB(7, 0, 0, 0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
                backgroundColor: Color.fromRGBO(239, 56, 103, 50),
              ),

              // Contenido visual del boton, que sera un icono y un texto
              child: Row(
                children: [
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(Icons.gamepad, color: Colors.blue, size: 25),
                  ),

                  Text(
                    "Go!!",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
