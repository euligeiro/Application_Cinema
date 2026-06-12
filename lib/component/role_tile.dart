import 'package:custom_cached_image/custom_cached_image.dart';
import 'package:flutter/material.dart';
import 'package:acteurs/model/role.dart';

class RoleTile extends StatelessWidget {
  final Role role;

  const RoleTile({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return 
    Container(
      padding: const EdgeInsets.all(8.0),
      child: 
        Row(
        children:[
          Column(
            children: [
              CustomCachedImage(
                height: 100,
                width: 100,
                imageUrl:
                    "https://img.neotech.fr/cgi/images/tr:quality=50/cinema%2fposters%2f${role.filmId}.jpg",
                borderRadius: 10,
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role.titre,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  role.alias,
                  style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 8),
                Row(
                  spacing: 8.0,
                  children: [
                    Icon(
                      Icons.calendar_month, size: 20, color: Color.fromARGB(255, 19, 3, 21),
                      ),
                    Text("${role.annee}"),
                    Icon(Icons.schedule, size: 20, color: Color.fromARGB(255, 19, 3, 21)),
                    Text("${role.duree} min"),
                    Icon(Icons.star, size: 20, color: Color.fromARGB(255, 19, 3, 21)),
                    Text("${role.votes}"),
                  ],
                  
                ),
                Text(role.genres.join(", "), style: const TextStyle(fontSize: 16, fontStyle: FontStyle.normal) ,)
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Row(
//       children: [
//       Icon(Icons.calendar_month, size: 40, color: Colors.purple),
//       Text("Année"),
//       Icon(Icons.schedule, size: 40, color: Colors.purple),
//       Text("Durée"),
//       Icon(Icons.star, size: 40, color: Colors.purple),
//       Text("Note"),

//     ],)
