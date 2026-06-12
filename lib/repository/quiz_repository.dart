import '../model/quiz.dart';
import '../model/question.dart';
import '../service/quiz_service.dart';

class QuizRepository {
  /// Récupère la liste des thèmes disponibles
  Future<List<Quiz>> getQuizThemes() async {
    final themes = await fetchQuizThemes();
    themes.sort((a, b) => a.nom.compareTo(b.nom));
    return themes;
  }

  /// Récupère un thème complet avec ses questions
  Future<Quiz> getQuizWithQuestions(int quizId) async {
    return await fetchQuizWithQuestions(quizId);
  }

  /// Récupère les questions d'un thème
  Future<List<Question>> getQuestions(int quizId) async {
    return await fetchQuestions(quizId);
  }

  /// Récupère l'URL de l'image d'un thème
  String getImageUrl(int quizId, {int width = 300}) {
    return getQuizImageUrl(quizId, width: width);
  }
}
