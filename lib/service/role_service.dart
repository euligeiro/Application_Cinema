//fonction pour chercher la liste

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:acteurs/model/role.dart';

//un futur = appel asynchrone avec quelque chose qui va venir| envoyer en arrière plan la communication 
Future<List<Role>> fetchRoles(int personneId) async{   //on va avoir une liste de rôles dans le futur 

  final response = await http.get(  //await permet d'attendre | toujours dans une fonction asynchrone pas dans le prog principal parce que ça va se bloquer
    Uri.parse('https://api.neotech.fr/equipes?personne_id=eq.$personneId&role=eq.acteur&select=alias,role,films(film_id, titre, annee, duree, genres(*),votes(*))')
  );

  if(response.statusCode == 200){
    
    final List data = json.decode(response.body);
    return data.map((x) => Role.fromJson(x)).toList();
    //map -> chaque élément e de mon tableau JSON est converti en role 
    //chaque elément doit etre converti dans un raw
    }
  else{
      throw Exception('Erreur API');
      
  }
    
}