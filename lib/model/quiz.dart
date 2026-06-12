import 'question.dart';

class Quiz {
  final int quizId;
  final String nom;
  List<Question>? questions;

  Quiz({required this.quizId, required this.nom, this.questions});

  /// Constructeur à partir du JSON de la liste des quiz
  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(quizId: json['quiz_id'] as int, nom: json['quiz'] as String);
  }

  /// Constructeur avec les questions incluses
  factory Quiz.fromJsonWithQuestions(Map<String, dynamic> json) {
    final questionsList = json['questions'] as List?;
    return Quiz(
      quizId: json['quiz_id'] as int,
      nom: json['quiz'] as String,
      questions: questionsList?.map((q) => Question.fromJson(q)).toList(),
    );
  }

  @override
  String toString() => nom;
}
