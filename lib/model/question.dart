import 'reponse.dart';

class Question {
  final String texte;
  final String bonneReponse;
  final List<String> mauvaisesReponses;

  List<Reponse>? _reponsesMelangeesCache;

  Question({
    required this.texte,
    required this.bonneReponse,
    required this.mauvaisesReponses,
  });

  /// Vérifie si la question est valide (tous les champs sont non vides)
  bool get estValide {
    return texte.trim().isNotEmpty &&
        bonneReponse.trim().isNotEmpty &&
        mauvaisesReponses.length >= 3 &&
        mauvaisesReponses.every((r) => r.trim().isNotEmpty);
  }

  factory Question.fromJson(Map<String, dynamic> json) {
    String texte = json['question'] as String? ?? '';
    String bonneReponse = json['reponse'] as String? ?? '';
    List<String> mauvaisesReponses = [];

    if (json['autres'] != null && json['autres'] is List) {
      mauvaisesReponses = List<String>.from(json['autres'] as List);
    }

    // NE PAS modifier les valeurs vides - on garde tel quel
    // La validation se fera via estValide
    // Si la bonne réponse est vide, elle reste vide
    // Si les autres réponses sont vides, elles restent vides

    return Question(
      texte: texte,
      bonneReponse: bonneReponse,
      mauvaisesReponses: mauvaisesReponses,
    );
  }

  List<Reponse> get reponsesMelangees {
    if (_reponsesMelangeesCache != null) {
      return _reponsesMelangeesCache!;
    }

    final toutesReponses = <Reponse>[
      Reponse(texte: bonneReponse, estCorrecte: true, reponseId: 0),
    ];

    for (int i = 0; i < mauvaisesReponses.length; i++) {
      toutesReponses.add(
        Reponse(
          texte: mauvaisesReponses[i].isNotEmpty
              ? mauvaisesReponses[i]
              : 'Réponse ${i + 1}',
          estCorrecte: false,
          reponseId: i + 1,
        ),
      );
    }

    toutesReponses.shuffle();

    for (int i = 0; i < toutesReponses.length; i++) {
      toutesReponses[i] = Reponse(
        texte: toutesReponses[i].texte,
        estCorrecte: toutesReponses[i].estCorrecte,
        reponseId: i,
      );
    }

    _reponsesMelangeesCache = toutesReponses;
    return _reponsesMelangeesCache!;
  }

  bool estCorrecte(String reponseTexte) {
    return reponseTexte == bonneReponse;
  }

  void reinitialiserEmbaralhamento() {
    _reponsesMelangeesCache = null;
  }
}
