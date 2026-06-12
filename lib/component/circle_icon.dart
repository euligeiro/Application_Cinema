import 'package:flutter/material.dart';

class CircleIcon extends StatelessWidget {
  final IconData icon;
  final MaterialPageRoute route;

  const CircleIcon({super.key, required this.icon, required this.route});

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: () {
        Navigator.push(context, route);
      },
      elevation: 2.0,
      fillColor: const Color.fromRGBO(123, 44, 191, 1),
      padding: EdgeInsets.all(15),
      shape: CircleBorder(),
      child: Icon(icon, size: 35, color: Colors.white),
    );
  }
}
