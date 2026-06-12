import 'package:flutter/material.dart';

class AnimationScore extends StatefulWidget {
  final int score;
  final int scoreMax;
  final VoidCallback onAnimationTerminee;

  const AnimationScore({
    super.key,
    required this.score,
    required this.scoreMax,
    required this.onAnimationTerminee,
  });

  @override
  State<AnimationScore> createState() => _AnimationScoreState();
}

class _AnimationScoreState extends State<AnimationScore>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animationPosition;
  late Animation<double> _animationScale;
  late Animation<int> _animationScore;
  int _scoreActuel = 0;

  @override
  void initState() {
    super.initState();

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
        widget.onAnimationTerminee();
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _animationScale.value,
          child: Transform.translate(
            offset: Offset(0, _animationPosition.value),
            child: Container(
              padding: const EdgeInsets.all(32),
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
                  const Text(
                    '🏆 RÉSULTAT 🏆',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 32),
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
                    style: const TextStyle(fontSize: 18, color: Colors.white70),
                  ),
                  const SizedBox(height: 24),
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
    );
  }
}
