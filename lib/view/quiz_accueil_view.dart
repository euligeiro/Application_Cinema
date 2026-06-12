import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'quiz_selection_view.dart';

class QuizAccueilView extends StatefulWidget {
  const QuizAccueilView({super.key});

  @override
  State<QuizAccueilView> createState() => _QuizAccueilViewState();
}

class _QuizAccueilViewState extends State<QuizAccueilView> {
  final TextEditingController _nomController = TextEditingController();
  String? _nomSauvegarde;

  @override
  void initState() {
    super.initState();
    _chargerNom();
  }

  Future<void> _chargerNom() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nomSauvegarde = prefs.getString('joueur_nom');
      if (_nomSauvegarde != null) {
        _nomController.text = _nomSauvegarde!;
      }
    });
  }

  Future<void> _sauvegarderNom(String nom) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('joueur_nom', nom);
  }

  void _continuer() {
    final nom = _nomController.text.trim();
    if (nom.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer votre nom')),
      );
      return;
    }
    _sauvegarderNom(nom);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const QuizSelectionView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Cinéma'),
        backgroundColor: const Color(0xFF7B2CBF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.quiz, size: 80, color: Color(0xFF7B2CBF)),
            const SizedBox(height: 32),
            const Text(
              'Bienvenue au Quiz Cinéma!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Testez vos connaissances sur le cinéma',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 48),
            TextField(
              controller: _nomController,
              decoration: InputDecoration(
                labelText: 'Votre nom',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.person),
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _continuer(),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _continuer,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7B2CBF),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Commencer', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
