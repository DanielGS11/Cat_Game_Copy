import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/select_avatar.dart';
import 'package:flutter_application_cat_game/terms_conditions.dart';
import 'package:flutter_application_cat_game/winner.dart';

import 'glass_tile_game.dart';
import 'home.dart';
import 'opponents.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',

      routes: {
        '/': (context) => HomeScreen(),
        '/Terms_Conditions': (context) => TermsConditionsScreen(),
        '/Select_Avatar': (context) => AvatarScreen(),
        '/Oponents': (context) => OponentScreen(),
        '/Game': (context) => GlassGameScreen(),
        '/Winner': (context) => Winner()
      },
    );
  }
}
