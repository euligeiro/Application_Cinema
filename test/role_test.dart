import 'package:flutter_test/flutter_test.dart';
import 'package:acteurs/model/role.dart';
import 'package:acteurs/service/role_service.dart';

void main() {

  group("Classe Role", () {

    
    test("Conversion JSON",() {
     //expect(1, 1);  // 1 est égal à 1, le test passe
     String str =
        '''
        {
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
        }
        ''';
      Role result = Role.frowRawJson(str);
      Role origine = Role(
          alias: "Han Solo",
          role: "acteur",
          annee: 1977,
          duree: 121,
          titre: "La Guerre des étoiles",
          votes: null,
          genres: ["Aventure", "Action", "Science-Fiction"],
          filmId: 11
      );
       

      expect(result, origine);    //operateur ==
        });
    
    test ("Appel API", () async {

      final result = await fetchRoles(3);

      expect(result.length, 29);
      expect(result, isNotEmpty);
      expect(result[1].titre, "Apocalypse Now");

      final acteur2 = await fetchRoles(1245);
      expect(acteur2, isNotEmpty); 
      expect(acteur2.length, 3);
      expect(acteur2[2].alias, "Major Motoko Kusanagi (Mira Killian)");
      expect(acteur2[2].titre, "Ghost in the Shell"); 
    });
  });
}