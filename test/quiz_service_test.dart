import 'package:flutter_test/flutter_test.dart';
import 'package:acteurs/service/quiz_service.dart';

void main() {
  group("Tests du QuizService", () {
    group("Génération des URLs d'images", () {
      test("URL pour le quiz_id 1", () {
        String url = getQuizImageUrl(1);

        expect(
          url,
          "https://img.neotech.fr/cgi/images/tr:width=300,quality=80/cinema%2fquiz%2f1.png",
        );
        expect(url.startsWith("https://"), true);
      });

      test("URL avec largeur personnalisée", () {
        String url = getQuizImageUrl(2, width: 500);

        expect(
          url,
          "https://img.neotech.fr/cgi/images/tr:width=500,quality=80/cinema%2fquiz%2f2.png",
        );
      });

      test("URL avec qualité personnalisée", () {
        String url = getQuizImageUrl(3, quality: 90);

        expect(
          url,
          "https://img.neotech.fr/cgi/images/tr:width=300,quality=90/cinema%2fquiz%2f3.png",
        );
      });

      test("URL pour le quiz_id 3 (Sous marins)", () {
        String url = getQuizImageUrl(3);

        expect(
          url,
          "https://img.neotech.fr/cgi/images/tr:width=300,quality=80/cinema%2fquiz%2f3.png",
        );
      });
    });
  });
}
