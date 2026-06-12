import 'dart:convert';
//import 'package:acteurs/view/carte_view.dart';
import 'package:acteurs/view/home_view.dart';
import 'package:flutter/material.dart';
//import 'package:acteurs/view/role_view.dart';
//import 'package:acteurs/view/acteur_view.dart';
import 'model/acteur.dart';

void main() {
  print("test");

  // TESTS (optionnels - vous pouvez les garder ou les supprimer)
  Acteur a = Acteur(
    personneId: 1003,
    nom: "Jean Reno",
    metaphone: "JNRN",
    naissance: DateTime.parse("1948-07-30"),
    nationalite: "fr",
    drapeauUnicode: "FR",
    nbFilm: 10,
    age: 77,
    popularite: 144.789,
  );
  print(a);
  print(a.nom);

  String chaineActeur = '''
{
    "personne_id": 31,
    "nom": "Tom Hanks",
    "metaphone": "TMHNKS",
    "naissance": "1956-07-09",
    "age": 69,
    "deces": null,
    "nationalite": "us",
    "drapeau_unicode": "us",
    "nb_film": 21,
    "popularite": 131.335
  }
''';

  final Map<String, dynamic> jsonActeur = jsonDecode(chaineActeur);
  final Acteur b = Acteur.fromJson(jsonActeur);
  print(b);

  // LANCER L'APPLICATION FLUTTER - C'EST CE QUI MANQUAIT !
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Acteurs', home: HomeView());
  }
}
