import 'package:flutter/material.dart';

/// Widget chronomètre avec animation circulaire
class Chronometre extends StatelessWidget {
  final int tempsRestant;
  final int tempsMax;
  final double taille;

  const Chronometre({
    super.key,
    required this.tempsRestant,
    required this.tempsMax,
    this.taille = 60,
  });

  Color _getCouleur() {
    final ratio = tempsRestant / tempsMax;
    if (ratio > 0.6) return Colors.green;
    if (ratio > 0.3) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: taille,
      height: taille,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _getCouleur().withValues(alpha: 0.2),
        border: Border.all(color: _getCouleur(), width: 3),
      ),
      child: Center(
        child: Text(
          '$tempsRestant',
          style: TextStyle(
            fontSize: taille * 0.4,
            fontWeight: FontWeight.bold,
            color: _getCouleur(),
          ),
        ),
      ),
    );
  }
}
