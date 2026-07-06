import 'package:flutter/material.dart';
import 'package:myapp/theme/colors.dart';
import 'package:myapp/widget/tacheJ.dart';
import 'package:myapp/widget/tacheM.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Acceuil extends StatefulWidget {
  const Acceuil({super.key});

  @override
  State<Acceuil> createState() => _AcceuilState();
}

class _AcceuilState extends State<Acceuil> {
  
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔍 Search bar
          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blue, width: 1),
            ),
            child: TextField(
              onChanged: (value) {
                print(value);
              },
              decoration: InputDecoration(
                hintText: 'Rechercher',
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'Les Taches du jour',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),

          const SizedBox(height: 10),

          // 📅 Tâches du jour
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('tache')
                .where('userId', isEqualTo: user?.uid)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text('Erreur: ${snapshot.error}');
              }

              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              final taches = snapshot.data!.docs;

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: taches.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;

                    final date =
                        (data['date'] as Timestamp?)?.toDate() ??
                        DateTime.now();

                    final formattedDate =
                        "${date.day}/${date.month}/${date.year}";

                    return Tachej(
                      color: getPriorityColor(data['priority']),
                      nom: data['name'],
                      description: data['description'],
                      date: formattedDate,
                      priority: data['priority'],
                    );
                  }).toList(),
                ),
              );
            },
          ),
          const SizedBox(height: 13),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/task');
            },
            child: Column(
              children: [
                Text(
                  'Ajouter une tâche',
                  style: TextStyle(color: Colors.grey[800]),
                ),
                SizedBox(height: 3),
                Row(
                  children: [
                    Expanded(child: Divider(thickness: 1)),
                    Icon(Icons.add, color: AppColors.primaryColor, size: 30),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          Text(
            'Les Taches du mois',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),

          const SizedBox(height: 10),

          // 📋 Liste des tâches
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('tache')
                .where('userId', isEqualTo: user?.uid)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text('Erreur: ${snapshot.error}');
              }

              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              final taches = snapshot.data!.docs;

              return ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: taches.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;

                  return TacheM(
                    color: getPriorityColor(data['priority']),
                    nom: data['name'],
                    onDelete: () {
                      FirebaseFirestore.instance
                          .collection('tache')
                          .doc(doc.id)
                          .delete();
                    },
                    onEdit: () {
                      Navigator.pushNamed(
                        context,
                        '/task',
                        arguments: {'id': doc.id, 'data': data},
                      );
                    },
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}


Color getPriorityColor(String priority) {
  switch (priority) {
    case "haute":
      return AppColors.secondaryColor;

    case "moyenne":
      return AppColors.thirdColor;

    case "basse":
      return AppColors.fourthColor;

    default:
      return Colors.grey;
  }
}
