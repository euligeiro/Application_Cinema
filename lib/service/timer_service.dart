import 'dart:async';
import 'dart:ui';

/// Service de chronométrage pour les questions avec gestion du temps
class TimerService {
  Timer? _timer;
  int _tempsRestant = 0;
  final int _tempsLimite;
  final Function(int) onTick;
  final VoidCallback onTimeOut;

  TimerService({
    required int tempsLimite,
    required this.onTick,
    required this.onTimeOut,
  }) : _tempsLimite = tempsLimite;

  int get tempsRestant => _tempsRestant;
  bool get estActif => _timer != null && _timer!.isActive;

  void demarrer() {
    arreter();
    _tempsRestant = _tempsLimite;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_tempsRestant <= 0) {
        arreter();
        onTimeOut();
      } else {
        _tempsRestant--;
        onTick(_tempsRestant);
      }
    });
  }

  void arreter() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() {
    arreter();
  }
}

/// Calcule le score en fonction du temps de réponse
/// Plus la réponse est rapide, plus le bonus est grand
int calculerScoreAvecTemps(int scoreBase, int tempsRestant, int tempsMax) {
  // Bonus de temps : jusqu'à 50% de bonus selon la rapidité
  final double ratioTemps = tempsRestant / tempsMax;
  final int bonusTemps = (scoreBase * ratioTemps * 0.5).toInt();
  return scoreBase + bonusTemps;
}
