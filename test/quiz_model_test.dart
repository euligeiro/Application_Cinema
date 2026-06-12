import 'package:flutter_test/flutter_test.dart';
import 'package:acteurs/model/question.dart';
import 'package:acteurs/model/quiz.dart';
import 'package:acteurs/model/reponse.dart';

void main() {
  group("Tests des modèles du Quiz", () {
    test("Création d'une question", () {
      final question = Question(
        texte:
            "Quel est le nom du sous-marin dans 20 000 Lieues sous les mers ?",
        bonneReponse: "Nautilus",
        mauvaisesReponses: ["Titanic", "Red October", "Yellow Submarine"],
      );

      expect(question.texte, isNotEmpty);
      expect(question.bonneReponse, "Nautilus");
      expect(question.mauvaisesReponses.length, 3);
      expect(question.estValide, true);
    });

    test("Vérification d'une bonne réponse", () {
      final question = Question(
        texte: "Question test",
        bonneReponse: "Bonne réponse",
        mauvaisesReponses: ["Mauvaise 1", "Mauvaise 2", "Mauvaise 3"],
      );

      expect(question.estCorrecte("Bonne réponse"), true);
      expect(question.estCorrecte("Mauvaise réponse"), false);
    });

    test("Question invalide avec champs vides", () {
      final question = Question(
        texte: "",
        bonneReponse: "",
        mauvaisesReponses: ["", "", ""],
      );

      expect(question.estValide, false);
    });

    test("Création d'un quiz", () {
      final quiz = Quiz(quizId: 1, nom: "Quiz Test", questions: []);

      expect(quiz.quizId, 1);
      expect(quiz.nom, "Quiz Test");
    });

    test("Création d'une réponse", () {
      final reponse = Reponse(
        reponseId: 1,
        texte: "Ma réponse",
        estCorrecte: true,
      );

      expect(reponse.reponseId, 1);
      expect(reponse.texte, "Ma réponse");
      expect(reponse.estCorrecte, true);
    });
  });
}
