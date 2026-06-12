import 'package:acteurs/component/circle_icon.dart';
import 'package:acteurs/view/acteur_view.dart';
import 'package:acteurs/view/carte_view.dart';
import 'package:acteurs/view/quiz_accueil_view.dart'; // Ajouter cet import
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 80, bottom: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.fromRGBO(123, 44, 191, 1), Color(0xFF240046)],
              ),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.elliptical(300, 80),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  'PWA Cinema',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 4,
                        color: Colors.black45,
                        offset: Offset(1, 2),
                      ),
                    ],
                  ),
                ),
                SvgPicture.asset('assets/cinema.svg', height: 300, width: 300),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CircleIcon(
                icon: Icons.location_on,
                route: MaterialPageRoute(builder: (_) => const CarteView()),
              ),
              CircleIcon(
                icon: Icons.theater_comedy,
                route: MaterialPageRoute(builder: (_) => const ActeurView()),
              ),
              // Bouton QUIZ - remplace le 3ème bouton
              CircleIcon(
                icon: Icons.quiz,
                route: MaterialPageRoute(
                  builder: (_) => const QuizAccueilView(),
                ),
              ),
              CircleIcon(
                icon: Icons.theaters,
                route: MaterialPageRoute(builder: (_) => const ActeurView()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
