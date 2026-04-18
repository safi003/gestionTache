import 'package:flutter/material.dart';

class TacheM extends StatelessWidget {
  final Color color;
  final String nom;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TacheM({
    super.key,
    required this.color,
    required this.nom,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child:Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: (){
              Navigator.pushNamed(context, '/task');
            },
            child: Text(
              nom,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              )
            )  
          ),
          const SizedBox(width: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit, color: Colors.white),
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete, color: Colors.white),
              ),
            ],
          )
        ],
      ),
    );
  }
}