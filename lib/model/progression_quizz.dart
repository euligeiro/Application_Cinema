import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// Modelo para acompanhar a progressão do jogador num quiz
class ProgressionQuiz {
  final int quizId;
  int meilleurScore;
  DateTime dernierePartie;
  List<int> questionsRepondues;
  bool estTermine;

  ProgressionQuiz({
    required this.quizId,
    required this.meilleurScore,
    required this.dernierePartie,
    required this.questionsRepondues,
    required this.estTermine,
  });

  /// Crée une progression vide pour un nouveau quiz
  factory ProgressionQuiz.vide(int quizId) {
    return ProgressionQuiz(
      quizId: quizId,
      meilleurScore: 0,
      dernierePartie: DateTime.now(),
      questionsRepondues: [],
      estTermine: false,
    );
  }

  /// Calcule le pourcentage de progression (base sur 10 questions)
  int get pourcentage {
    if (questionsRepondues.isEmpty) return 0;
    return (questionsRepondues.length / 10 * 100).toInt();
  }

  /// Convertit en Map pour la sérialisation
  Map<String, dynamic> toJson() => {
    'quiz_id': quizId,
    'meilleur_score': meilleurScore,
    'derniere_partie': dernierePartie.toIso8601String(),
    'questions_repondues': questionsRepondues,
    'est_termine': estTermine,
  };

  /// Crée une progression à partir d'un Map
  factory ProgressionQuiz.fromJson(Map<String, dynamic> json) {
    return ProgressionQuiz(
      quizId: json['quiz_id'] as int,
      meilleurScore: json['meilleur_score'] as int,
      dernierePartie: DateTime.parse(json['derniere_partie'] as String),
      questionsRepondues: List<int>.from(json['questions_repondues'] as List),
      estTermine: json['est_termine'] as bool,
    );
  }

  /// Sauvegarde la progression dans SharedPreferences
  Future<void> sauvegarder() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'progression_quiz_$quizId';
    await prefs.setString(key, jsonEncode(toJson()));
  }

  /// Charge la progression depuis SharedPreferences
  static Future<ProgressionQuiz?> charger(int quizId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'progression_quiz_$quizId';
    final data = prefs.getString(key);

    if (data == null) return null;

    try {
      final json = jsonDecode(data) as Map<String, dynamic>;
      return ProgressionQuiz.fromJson(json);
    } catch (e) {
      return null;
    }
  }

  /// Ajoute une question répondue
  Future<void> ajouterQuestionRepondue(int questionIndex) async {
    if (!questionsRepondues.contains(questionIndex)) {
      questionsRepondues.add(questionIndex);
      await sauvegarder();
    }
  }

  /// Vérifie si le quiz est complété
  bool estComplet(int totalQuestions) {
    return questionsRepondues.length >= totalQuestions;
  }
}
