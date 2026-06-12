import 'package:flutter_test/flutter_test.dart';

// Simuler la fonction de calcul de score
int calculerScore(int scoreBase, int tempsRestant, int tempsMax) {
  if (tempsMax <= 0) return scoreBase;
  final double ratio = tempsRestant / tempsMax;
  final int bonus = (scoreBase * ratio * 0.5).toInt();
  return scoreBase + bonus;
}

// Simuler la fonction de niveau
String getNiveauJoueur(int score, int scoreMax) {
  final pourcentage = (score / scoreMax) * 100;
  if (pourcentage >= 90) return "Légende";
  if (pourcentage >= 75) return "Maître";
  if (pourcentage >= 60) return "Cinéphile";
  if (pourcentage >= 45) return "Amateur";
  if (pourcentage >= 30) return "Spectateur";
  if (pourcentage >= 15) return "Débutant";
  if (pourcentage > 0) return "Novice";
  return "À découvrir";
}

void main() {
  group("Tests du calculateur de score", () {
    test("Score parfait", () {
      expect(calculerScore(100, 15, 15), 150);
      expect(calculerScore(100, 14, 15), 146);
    });

    test("Score nul", () {
      expect(calculerScore(0, 15, 15), 0);
      expect(calculerScore(0, 10, 15), 0);
    });

    test("Différents scores de base", () {
      expect(calculerScore(50, 15, 15), 75);
      expect(calculerScore(200, 15, 15), 300);
    });
  });

  group("Tests du niveau joueur", () {
    test("Niveau Légende (90-100%)", () {
      expect(getNiveauJoueur(90, 100), "Légende");
      expect(getNiveauJoueur(95, 100), "Légende");
      expect(getNiveauJoueur(100, 100), "Légende");
    });

    test("Niveau Maître (75-89%)", () {
      expect(getNiveauJoueur(75, 100), "Maître");
      expect(getNiveauJoueur(80, 100), "Maître");
      expect(getNiveauJoueur(89, 100), "Maître");
    });

    test("Niveau Cinéphile (60-74%)", () {
      expect(getNiveauJoueur(60, 100), "Cinéphile");
      expect(getNiveauJoueur(70, 100), "Cinéphile");
    });

    test("Niveau Amateur (45-59%)", () {
      expect(getNiveauJoueur(45, 100), "Amateur");
      expect(getNiveauJoueur(50, 100), "Amateur");
    });

    test("Niveau Spectateur (30-44%)", () {
      expect(getNiveauJoueur(30, 100), "Spectateur");
      expect(getNiveauJoueur(40, 100), "Spectateur");
    });

    test("Niveau Débutant (15-29%)", () {
      expect(getNiveauJoueur(15, 100), "Débutant");
      expect(getNiveauJoueur(20, 100), "Débutant");
    });

    test("Niveau Novice (1-14%)", () {
      expect(getNiveauJoueur(5, 100), "Novice");
      expect(getNiveauJoueur(10, 100), "Novice");
    });

    test("Niveau À découvrir (0%)", () {
      expect(getNiveauJoueur(0, 100), "À découvrir");
    });
  });
}
