import 'package:flutter/material.dart';
import 'package:myapp/theme/colors.dart';

class DetailTache extends StatelessWidget {
  final String nom;
  final String description;
  final String date;

  const DetailTache({super.key, required this.nom, required this.description, required this.date});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tache',
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Icon(Icons.notifications, color: AppColors.primaryColor, size: 30),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(nom, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(date),
            SizedBox(height: 10),
            Text(description)
          ],
        ),
        ),
    );
  }
}
