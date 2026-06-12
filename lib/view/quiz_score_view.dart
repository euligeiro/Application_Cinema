import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../component/niveau_image.dart';
import 'quiz_selection_view.dart';
import 'home_view.dart';
import 'quiz_jeu_view.dart';

class QuizScoreView extends StatefulWidget {
  final int score;
  final int scoreMax;
  final int quizId;
  final String quizNom;

  const QuizScoreView({
    super.key,
    required this.score,
    required this.scoreMax,
    required this.quizId,
    required this.quizNom,
  });

  @override
  State<QuizScoreView> createState() => _QuizScoreViewState();
}

class _QuizScoreViewState extends State<QuizScoreView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animationPosition;
  late Animation<double> _animationScale;
  late Animation<int> _animationScore;

  int _scoreActuel = 0;
  String? _nomJoueur;
  bool _animationTerminee = false;
  int? _meilleurScore;

  @override
  void initState() {
    super.initState();
    _chargerNomJoueur();
    _chargerMeilleurScore();
    _demarrerAnimation();
  }

  Future<void> _chargerNomJoueur() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nomJoueur = prefs.getString('joueur_nom') ?? 'Joueur';
    });
  }

  Future<void> _chargerMeilleurScore() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'meilleur_score_${widget.quizId}';
    setState(() {
      _meilleurScore = prefs.getInt(key) ?? 0;
    });
  }

  void _demarrerAnimation() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _animationPosition = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.bounceOut),
    ).drive(Tween<double>(begin: -400, end: 0));

    _animationScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 1.0, curve: Curves.elasticOut),
    ).drive(Tween<double>(begin: 0.9, end: 1.0));

    _animationScore = IntTween(begin: 0, end: widget.score).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.1, 0.95, curve: Curves.easeOutQuart),
      ),
    );

    _animationScore.addListener(() {
      setState(() {
        _scoreActuel = _animationScore.value;
      });
    });

    _controller.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _animationTerminee = true;
          });
        }
      });
    });
  }

  // Niveau du joueur basé sur le pourcentage de score
  String get _niveauJoueur {
    final pourcentage = (widget.score / widget.scoreMax) * 100;

    if (pourcentage >= 90) {
      return '🌟 LÉGENDE DU CINÉMA 🌟';
    } else if (pourcentage >= 75) {
      return '🎬 MAÎTRE DU 7ÈME ART 🎬';
    } else if (pourcentage >= 60) {
      return '⭐ CINÉPHILE CONFIRMÉ ⭐';
    } else if (pourcentage >= 45) {
      return '🎞️ AMATEUR ÉCLAIRÉ 🎞️';
    } else if (pourcentage >= 30) {
      return '🍿 SPECTATEUR ASSIDU 🍿';
    } else if (pourcentage >= 15) {
      return '📽️ DÉBUTANT MOTIVÉ 📽️';
    } else if (pourcentage > 0) {
      return '🎫 NOVICE EN PROGRÈS 🎫';
    } else {
      return '❓ À DÉCOUVRIR ❓';
    }
  }

  // Description du niveau
  String get _descriptionNiveau {
    final pourcentage = (widget.score / widget.scoreMax) * 100;

    if (pourcentage >= 90) {
      return 'Vous êtes incollable sur le cinéma !';
    } else if (pourcentage >= 75) {
      return 'Impressionnant ! Vous connaissez très bien votre sujet.';
    } else if (pourcentage >= 60) {
      return 'Bon niveau ! Continuez à explorer le 7ème art.';
    } else if (pourcentage >= 45) {
      return 'Pas mal ! Un petit effort et vous passerez au niveau supérieur.';
    } else if (pourcentage >= 30) {
      return 'Vous commencez bien ! Regardez plus de films pour progresser.';
    } else if (pourcentage >= 15) {
      return 'Chaque quiz est une opportunité d\'apprendre. Continuez !';
    } else if (pourcentage > 0) {
      return 'Ne lâchez rien ! La culture cinéma s\'acquiert avec le temps.';
    } else {
      return 'Réessayez ce quiz pour débloquer votre premier niveau !';
    }
  }

  // Icône du niveau
  IconData get _iconeNiveau {
    final pourcentage = (widget.score / widget.scoreMax) * 100;

    if (pourcentage >= 90) return Icons.emoji_events;
    if (pourcentage >= 75) return Icons.star;
    if (pourcentage >= 60) return Icons.workspace_premium;
    if (pourcentage >= 45) return Icons.trending_up;
    if (pourcentage >= 30) return Icons.school;
    if (pourcentage >= 15) return Icons.auto_graph;
    return Icons.help_outline;
  }

  // Couleur du niveau
  Color get _couleurNiveau {
    final pourcentage = (widget.score / widget.scoreMax) * 100;

    if (pourcentage >= 90) return Colors.amber;
    if (pourcentage >= 75) return Colors.deepPurple;
    if (pourcentage >= 60) return Colors.blue;
    if (pourcentage >= 45) return Colors.green;
    if (pourcentage >= 30) return Colors.orange;
    if (pourcentage >= 15) return const Color(0xFF7B2CBF);
    return Colors.grey;
  }

  void _allerAccueil() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const HomeView()),
      (route) => false,
    );
  }

  void _nouveauQuiz() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const QuizSelectionView()),
      (route) => false,
    );
  }

  void _rejouerMemeQuiz() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            QuizJeuView(quizId: widget.quizId, quizNom: widget.quizNom),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultat du Quiz'),
        backgroundColor: const Color(0xFF7B2CBF),
        automaticallyImplyLeading: false,
        // PAS de score dans l'AppBar
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animation de chute du score
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _animationScale.value,
                    child: Transform.translate(
                      offset: Offset(0, _animationPosition.value),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF7B2CBF), Color(0xFF240046)],
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              _nomJoueur ?? 'Joueur',
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.white70,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '🏆 SCORE FINAL 🏆',
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              '$_scoreActuel',
                              style: const TextStyle(
                                fontSize: 72,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    blurRadius: 15,
                                    color: Colors.black45,
                                    offset: Offset(3, 3),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'sur ${widget.scoreMax} points',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: 200,
                              child: LinearProgressIndicator(
                                value: widget.scoreMax > 0
                                    ? _scoreActuel / widget.scoreMax
                                    : 0,
                                backgroundColor: Colors.white24,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Colors.amber,
                                ),
                                minHeight: 10,
                              ),
                            ),
                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // Résultat final après l'animation
              if (_animationTerminee) ...[
                // Image du niveau
                NiveauImage(
                  score: widget.score,
                  scoreMax: widget.scoreMax,
                  taille: 100,
                ),
                const SizedBox(height: 16),

                // Niveau du joueur
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [_couleurNiveau, _couleurNiveau.withOpacity(0.7)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: _couleurNiveau.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_iconeNiveau, color: Colors.white, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        _niveauJoueur,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Description du niveau
                Text(
                  _descriptionNiveau,
                  style: TextStyle(
                    fontSize: 14,
                    color: _couleurNiveau,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // Détail du score (uniquement ici, pas dans l'AppBar)
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text(
                          'Détail du score',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${widget.score}',
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7B2CBF),
                          ),
                        ),
                        Text(
                          'sur ${widget.scoreMax} points maximum',
                          style: const TextStyle(color: Colors.grey),
                        ),
                        if (_meilleurScore != null &&
                            _meilleurScore! > 0 &&
                            _meilleurScore! > widget.score)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.emoji_events,
                                  color: Colors.amber,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Record: $_meilleurScore points',
                                  style: const TextStyle(
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: widget.score / widget.scoreMax,
                          backgroundColor: Colors.grey.shade300,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.amber,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Boutons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _allerAccueil,
                        icon: const Icon(Icons.home, size: 18),
                        label: const Text('Accueil'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF7B2CBF),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _rejouerMemeQuiz,
                        icon: const Icon(Icons.replay, size: 18),
                        label: const Text('Rejouer'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF7B2CBF),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _nouveauQuiz,
                        icon: const Icon(Icons.quiz, size: 18),
                        label: const Text('Nouveau'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7B2CBF),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
