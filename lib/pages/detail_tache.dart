import 'package:flutter/material.dart';
import 'package:myapp/theme/colors.dart';

class DetailTache extends StatefulWidget {
  final String nom;
  final String description;
  final String date;
  final String priority;
 

  const DetailTache({super.key, required this.nom, required this.description, required this.date, required this.priority});

  @override
  State<DetailTache> createState() => _DetailTacheState();
}

class _DetailTacheState extends State<DetailTache> {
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
            Text(widget.nom, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(widget.date),
            SizedBox(height: 10),
            Text(widget.description),
            SizedBox(height: 10),
            Text(widget.priority),
            SizedBox(height: 10),

Container(
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  decoration: BoxDecoration(
    color: getPriorityColor(widget.priority),
    borderRadius: BorderRadius.circular(20),
  ),
  child: Text(
    widget.priority,
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
),
          ],
        ),
        ),
    );
  }
}
Color getPriorityColor(String priority) {
  switch (priority) {
    case "haute":
      return Colors.red;

    case "moyenne":
      return Colors.orange;

    case "basse":
      return Colors.green;

    default:
      return Colors.grey;
  }
}
