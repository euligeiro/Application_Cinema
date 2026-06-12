class Acteur {
    final int personneId; //final -> on ne peut plus modifier | on n'a plus de setter
    final String nom;
    final String metaphone;
    final DateTime naissance;
    final int? age;
    final DateTime? deces; //nullable |  "?" -> il peut prendre la valeur null 
    final String nationalite;
    final String? drapeauUnicode;
    final int nbFilm;
    final double popularite;

    //Constructeur
    Acteur({  //l'accolade -> paramètres nommés | on peut mettre dans l'ordre souhaité et on peut ignorer les null
    required this.personneId,   //required = tsy afaka atao null
    required this.nom, 
    required this.metaphone,
    required this.naissance, 
             this.age, 
             this.deces, 
    required this.nationalite, 
             this.drapeauUnicode, 
    required this.nbFilm, 
    required this.popularite
    });

    //Constructeur de type factory
    //on construit un Acteur à partir d'un JSON
    factory Acteur.fromJson(Map<String, dynamic> json){ //les paramètres viennent du JSON 

      return Acteur( //on retourne un Acteur
            personneId: json['personne_id'] as int ,  // TRANSCRIPTION -> propriété dans acteur.dart : json['le texte dans JSON'] as le type
            nom: json['nom'] as String,
            metaphone: json['metaphone'] as String,
            naissance: DateTime.parse(json['naissance'] as String),
            age:  json['age'] != null? json['age'] as int : null,

            deces: json['deces'] != null ? DateTime.parse(json['deces'] as String) : null ,

            nationalite: json['nationalite'] as String,

            drapeauUnicode: json['drapeau_unicode'] != null ? json['drapeau_unicode'] as String : null,
            
            nbFilm: json['nb_film'] as int,
            popularite: (json['popularite'] as num).toDouble() ,
      );
    }
    @override
    String toString(){
      return "$nom a fait $nbFilm films";
    }

    
}