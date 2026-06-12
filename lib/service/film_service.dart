//fonction pour chercher la liste

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/film.dart';

//un futur = quelque chose à venir| envoyer en arrière plan la communication 
Future<Film> fetchFilm(int filmId) async{   //on va avoir une liste de films dans le futur 

  final response = await http.get(  //await permet d'attendre | toujours dans une fonction asynchrone pas dans le prog principal parce que ça va se bloquer
    //Uri.parse('https://api.neotech.fr/films')
    Uri.parse('https://api.neotech.fr/films?film_id=eq.$filmId')
  );

  if(response.statusCode == 200){
    final List data = json.decode(response.body);
    return Film.fromJson(data[0]);
    //map -> chaque élément e de mon tableau JSON est converti en film
    }
  else{
      throw Exception("Erreur API");
  }
    
}