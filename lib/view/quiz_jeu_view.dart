import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../repository/quiz_repository.dart';
//import '../model/quiz.dart';
import '../model/question.dart';
import '../model/reponse.dart';
import '../service/timer_service.dart';
//import '../component/chronometre.dart';
import 'quiz_score_view.dart';

class QuizJeuView extends StatefulWidget {
  final int quizId;
  final String quizNom;

  const QuizJeuView({super.key, required this.quizId, required this.quizNom});

  @override
  State<QuizJeuView> createState() => _QuizJeuViewState();
}

class _QuizJeuViewState extends State<QuizJeuView> {
  final QuizRepository _repository = QuizRepository();

  List<Question> _questions = [];
  int _questionIndex = 0;
  int _score = 0;
  bool _estEnCours = true;
  bool _estChargement = true;
  String? _erreur;

  TimerService? _timerService;
  static const int _tempsParQuestion = 15;
  int _tempsRestant = _tempsParQuestion;

  @override
  void initState() {
    super.initState();
    _chargerQuestions();
  }

  Future<void> _chargerQuestions() async {
    try {
      final quiz = await _repository.getQuizWithQuestions(widget.quizId);
      setState(() {
        _questions = quiz.questions ?? [];
        _estChargement = false;
      });
      if (_questions.isNotEmpty) {
        _demarrerChronometre();
      }
    } catch (e) {
      setState(() {
        _erreur = 'Erreur: $e';
        _estChargement = false;
      });
    }
  }

  void _demarrerChronometre() {
    _timerService = TimerService(
      tempsLimite: _tempsParQuestion,
      onTick: (temps) {
        if (mounted) {
          setState(() {
            _tempsRestant = temps;
          });
        }
      },
      onTimeOut: () {
        if (mounted && _estEnCours) {
          _reponseInvalide();
        }
      },
    );
    _timerService!.demarrer();
  }

  void _reponseChoisie(Reponse reponse) {
    if (!_estEnCours) return;

    _timerService?.arreter();

    final questionActuelle = _questions[_questionIndex];
    final estCorrecte = questionActuelle.estCorrecte(reponse.texte);

    if (estCorrecte) {
      final bonus = ((_tempsRestant / _tempsParQuestion) * 50).toInt();
      final points = 100 + bonus;
      setState(() {
        _score += points;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Bonne réponse! +$points points'),
          backgroundColor: Colors.green,
          duration: const Duration(milliseconds: 500),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(' Mauvaise réponse!'),
          backgroundColor: Colors.red,
          duration: Duration(milliseconds: 500),
        ),
      );
    }

    _passerQuestionSuivante();
  }

  void _reponseInvalide() {
    if (!_estEnCours) return;

    setState(() {
      _estEnCours = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('⏰ Temps écoulé!'),
        backgroundColor: Colors.orange,
      ),
    );

    _passerQuestionSuivante();
  }

  void _passerQuestionSuivante() {
    if (_questionIndex + 1 < _questions.length) {
      setState(() {
        _questionIndex++;
        _estEnCours = true;
        _tempsRestant = _tempsParQuestion;
      });
      _demarrerChronometre();
    } else {
      _terminerQuiz();
    }
  }

  Future<void> _terminerQuiz() async {
    _timerService?.dispose();

    final prefs = await SharedPreferences.getInstance();
    final key = 'meilleur_score_${widget.quizId}';
    final ancienScore = prefs.getInt(key) ?? 0;

    if (_score > ancienScore) {
      await prefs.setInt(key, _score);
    }

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => QuizScoreView(
            score: _score,
            scoreMax: _questions.length * 150,
            quizId: widget.quizId,
            quizNom: widget.quizNom,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _timerService?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.quizNom),
        backgroundColor: const Color(0xFF7B2CBF),
        // Afficher le score dans l'AppBar
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(
                  '$_score',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: _estChargement
          ? const Center(child: CircularProgressIndicator())
          : _erreur != null
          ? Center(child: Text(_erreur!))
          : _questions.isEmpty
          ? const Center(child: Text('Aucune question disponible'))
          : _buildQuestionWidget(),
    );
  }

  Widget _buildQuestionWidget() {
    final question = _questions[_questionIndex];
    final reponses = question.reponsesMelangees;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icône et texte
                  Row(
                    children: [
                      Icon(
                        Icons.timer,
                        size: 28,
                        color: _tempsRestant <= 5
                            ? Colors.red
                            : const Color(0xFF7B2CBF),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Temps restant',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          Text(
                            '${_tempsRestant}s',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: _tempsRestant <= 5
                                  ? Colors.red
                                  : const Color(0xFF7B2CBF),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Barre de progression circulaire
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      value: _tempsRestant / _tempsParQuestion,
                      strokeWidth: 5,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _tempsRestant <= 5
                            ? Colors.red
                            : const Color(0xFF7B2CBF),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Progression des questions
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: (_questionIndex + 1) / _questions.length,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF7B2CBF),
                  ),
                  minHeight: 8,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${_questionIndex + 1}/${_questions.length}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7B2CBF),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Question
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF7B2CBF).withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              question.texte,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 32),

          // Réponses
          Expanded(
            child: ListView(
              children: reponses.map((reponse) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _estEnCours
                          ? () => _reponseChoisie(reponse)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF7B2CBF),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        elevation: 2,
                      ),
                      child: Text(
                        reponse.texte,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
