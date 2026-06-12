//dispo ici https://api.neotech.fr/films
//repository et service aussi
// "serie_id": null, "slogan": null, "updated_at": null,     "titre_original

class Film{
  
    final int filmId;
    final String titre;
    final String? titreOriginal;  //nullable
    final int annee;
    final String sortie;
    final int duree;
    final int? serieId;         //nullable
    final String? slogan;       //nullable
    final List<String> pays;
    final DateTime createdAt;
    final DateTime? updatedAt;   //nullable

    //Constructeur
    Film({  //l'accolade -> paramètres nommés | on peut mettre dans l'ordre souhaité et on peut ignorer les null
    required this.filmId,   //required = tsy afaka atao null
    required this.titre, 
             this.titreOriginal,
    required this.annee, 
    required this.sortie,
    required this.duree,
             this.serieId,
             this.slogan,
    required this.pays,
    required this.createdAt,
             this.updatedAt
    });

    //Constructeur de type factory
    //on construit un Acteur à partir d'un JSON
    factory Film.fromJson(Map<String, dynamic> json){ //les paramètres viennent du JSON 

      return Film( //on retourne un Acteur
            filmId: json['film_id'] as int ,  // TRANSCRIPTION -> propriété dans film.dart : json['le texte dans JSON'] as le type
            titre: json['titre'] as String,
            //age:  json['age'] != null? json['age'] as int : null,
            titreOriginal: json['titre_original'] != null? json ['titre_original']as String : null,

            annee: json['annee'] as int,
            sortie: json['sortie'] as String,
            duree: json['duree'] as int,

            serieId: json['serie_id'] != null? json['serie_id'] as int: null,

            slogan: json['slogan'] != null? json['slogan'] as String :  null,

            pays: List<String>.from(json['pays'] as List),
            createdAt: DateTime.parse(json['created_at'] as String),
            updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at'] as String) : null
      );
    }

    @override
    String toString(){
      return "$titre ($annee)";
    }

}
        