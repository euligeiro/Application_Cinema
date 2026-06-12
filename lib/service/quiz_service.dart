import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/quiz.dart';
import '../model/question.dart';

/// Récupère la liste des thèmes de quiz
/// Utilise: https://api.neotech.fr/quizzes?select=quiz_id,quiz
Future<List<Quiz>> fetchQuizThemes() async {
  try {
    final response = await http.get(
      Uri.parse('https://api.neotech.fr/quizzes?select=quiz_id,quiz'),
      headers: {'Content-Type': 'application/json'},
    );

    print('fetchQuizThemes - Status code: ${response.statusCode}');

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Quiz.fromJson(e)).toList();
    } else {
      print('Erreur fetchQuizThemes: ${response.statusCode}');
      print('Body: ${response.body}');
      return [];
    }
  } catch (e) {
    print('Exception fetchQuizThemes: $e');
    return [];
  }
}

/// Récupère un thème avec toutes ses questions
/// Utilise: https://api.neotech.fr/quizzes?quiz_id=eq.1
Future<Quiz> fetchQuizWithQuestions(int quizId) async {
  try {
    // Essayer d'abord avec le format standard
    final response = await http.get(
      Uri.parse('https://api.neotech.fr/quizzes?quiz_id=eq.$quizId'),
      headers: {'Content-Type': 'application/json'},
    );

    print(
      'fetchQuizWithQuestions($quizId) - Status code: ${response.statusCode}',
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      if (data.isEmpty) {
        print('Quiz $quizId non trouvé dans la réponse');
        return Quiz(quizId: quizId, nom: 'Quiz $quizId', questions: []);
      }

      final quizData = data[0] as Map<String, dynamic>;

      List<Question> questions = [];

      // Vérifier si les questions existent
      if (quizData.containsKey('questions') && quizData['questions'] != null) {
        final questionsData = quizData['questions'];
        if (questionsData is List) {
          questions = questionsData
              .map((q) => Question.fromJson(q as Map<String, dynamic>))
              .where((q) => q.estValide)
              .toList();

          print(
            'Quiz $quizId: ${questionsData.length} questions trouvées, ${questions.length} valides',
          );
        }
      }

      return Quiz(
        quizId: quizData['quiz_id'] as int,
        nom: quizData['quiz'] as String,
        questions: questions,
      );
    } else {
      print('Erreur fetchQuizWithQuestions: ${response.statusCode}');
      print('Body: ${response.body}');

      // Retourner un quiz vide au lieu de lancer une exception
      return Quiz(quizId: quizId, nom: 'Quiz $quizId', questions: []);
    }
  } catch (e) {
    print('Exception fetchQuizWithQuestions: $e');
    return Quiz(quizId: quizId, nom: 'Quiz $quizId', questions: []);
  }
}

/// Récupère uniquement les questions d'un thème
Future<List<Question>> fetchQuestions(int quizId) async {
  final quiz = await fetchQuizWithQuestions(quizId);
  return quiz.questions ?? [];
}

/// Génère l'URL de l'image d'illustration d'un quiz
String getQuizImageUrl(int quizId, {int width = 300, int quality = 80}) {
  return 'https://img.neotech.fr/cgi/images/tr:width=$width,quality=$quality/cinema%2fquiz%2f$quizId.png';
}
