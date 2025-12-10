import 'package:flutter/material.dart';
/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras. 
[] TODO: El botón aparece cuando el usuario lee el contenido completo del texto. 
[] TOOD: Funcionalidad del slider. 
[] TODO: Mi código es legible y está bien comentando.
 */

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreen();
}

class _TermsConditionsScreen extends State<TermsConditionsScreen> {
  @override
  Widget build(BuildContext context) {
    List<dynamic> userData = ModalRoute.of(context)?.settings.arguments as List<dynamic>;
    return Scaffold(
      body: Text(userData.toString()),
    );
  }
}