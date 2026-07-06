import 'package:flutter/material.dart';
import 'package:myapp/pages/detail_tache.dart';

class Tachej extends StatelessWidget {
  final Color color;
  final String nom;
  final String description;
  final String date;
  final String priority;

  const Tachej({
    super.key,
    required this.color,
    required this.nom,
    required this.description,
    required this.date,
    required this.priority,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 100,
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailTache(
                nom: nom,
                description: description,
                date: date,
                priority: priority,
              ),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Tache: $nom',
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
