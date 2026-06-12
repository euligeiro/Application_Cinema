//import 'package:acteurs/model/film.dart';

import 'dart:convert';

import 'package:flutter/foundation.dart';

class Role {
  String alias;
  String role;
  int? annee;
  int duree;
  String titre;
  double? votes;
  List<String> genres;
  int filmId;

    Role({
        required this.alias,
        required this.role,
                 this.annee,
        required this.duree,
        required this.titre,
                this.votes,
        required this.genres,
        required this.filmId,

    });

    factory Role.frowRawJson(String str) => Role.fromJson(json.decode(str));
    // cette chaine de caractères est convertie en JSON puis en Role
    // factory frowRaxJson -> factory FormJson (Json en Objet classe)

    factory Role.fromJson(Map<String, dynamic> json)=> Role(
        alias: json['alias'] as String,
        role: json['role'] as String,
        annee: json['films'] != null ? json['films']['annee'] as int : null,        
        duree: json['films']['duree'] as int,
        titre: json['films']['titre'] as String,
        votes: json['films']['votes'] != null ? json['films']['votes']['moyenne'] as double : null,
        genres: List<String>.from((json['films']['genres'].map((x) => x['genre'] as String))),
        filmId: json['films']['film_id'] as int
      );
      
    @override
  int get hashCode => Object.hash(filmId, alias, role, titre, annee, duree);

  String get personneImageUrl => ''; //hache et placage dans des listes pour 

    @override
  bool operator ==(Object other) {
    return other is Role &&
        other.alias == alias &&
        other.filmId == filmId &&
        other.titre == titre &&
        other.annee == annee &&
        other.duree == duree &&
        other.votes == votes &&
        other.genres.length == genres.length &&
        listEquals(other.genres, genres) ;
  }

}


/** FAIRE TEST DEPUIS MAIN POUR VOIR SI LA CLASSE ROLE FONCTIONNE BIEN AVEC LE JSON et mettre une chaine
 * 
 * LIEN : https://api.neotech.fr/equipes?personne_id=eq.3&role=eq.acteur&select=alias,role,films(film_id,%20titre,%20annee,%20duree,%20genres(*),votes(*))
 * {
    "alias": "Han Solo",
    "role": "acteur",
    "films": {
      "annee": 1977,
      "duree": 121,
      "titre": "La Guerre des étoiles",
      "votes": null,
      "genres": [
        {
          "genre": "Aventure",
          "genre_id": 12
        },
        {
          "genre": "Action",
          "genre_id": 28
        },
        {
          "genre": "Science-Fiction",
          "genre_id": 878
        }
      ],
      "film_id": 11
    }
 */