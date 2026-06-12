import 'package:flutter/material.dart';

class NiveauImage extends StatelessWidget {
  final int score;
  final int scoreMax;
  final double taille;

  const NiveauImage({
    super.key,
    required this.score,
    required this.scoreMax,
    this.taille = 100,
  });

  int get niveau {
    if (scoreMax <= 0) return 1;
    final pourcentage = (score / scoreMax) * 100;
    if (pourcentage >= 66) return 3;
    if (pourcentage >= 33) return 2;
    return 1;
  }

  bool get estReussi => score > 0;

  String getImagePath() {
    return 'assets/images/level$niveau${estReussi ? '' : 'f'}.png';
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = getImagePath();

    return Image.asset(
      imagePath,
      width: taille,
      height: taille,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: taille,
          height: taille,
          decoration: BoxDecoration(
            color: estReussi ? Colors.green.shade100 : Colors.red.shade100,
            borderRadius: BorderRadius.circular(taille / 2),
            border: Border.all(color: Colors.grey.shade300, width: 2),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  estReussi ? Icons.emoji_events : Icons.sentiment_dissatisfied,
                  size: taille * 0.4,
                  color: estReussi ? Colors.amber : Colors.grey,
                ),
                const SizedBox(height: 4),
                Text(
                  'Niveau $niveau',
                  style: TextStyle(
                    fontSize: taille * 0.12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${((score / scoreMax) * 100).toInt()}%',
                  style: TextStyle(fontSize: taille * 0.1, color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
