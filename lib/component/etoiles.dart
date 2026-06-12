import 'package:flutter/material.dart';

class Etoiles extends StatelessWidget {
  const Etoiles({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          children: List.generate(5, (index) {
            return Icon(Icons.star, color: Colors.grey.shade200);
          }),
        ),
        Row(
          children: List.generate(4, (index) {
            var note;
            final pourcentage = (note - index);
            return Icon(Icons.star, color: Colors.amber);
          }),
        ),
      ],
    );
  }
}
