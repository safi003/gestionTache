import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:myapp/theme/colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/widget/tacheM.dart';
import 'package:myapp/pages/acceuil.dart';

class Profil extends StatefulWidget {
  const Profil({super.key});

  @override
  State<Profil> createState() => _ProfilState();
}

class _ProfilState extends State<Profil> {
  final TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final user = FirebaseAuth.instance.currentUser;

    nameController.text = user?.displayName ?? "";
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return Center(child: Text("Utilisateur non connecté"));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 Profil
            Row(
              children: [
                Icon(Icons.person_2_outlined, size: 80),

                SizedBox(width: 8),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.displayName ?? "Nom inconnu",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      user.email ?? "Email inconnu",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),

                Spacer(),

                IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Modifier le profil"),

                          content: TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                              hintText: "Nouveau nom",
                            ),
                          ),

                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("Annuler"),
                            ),

                            ElevatedButton(
                              onPressed: () async {
                                await user?.updateDisplayName(
                                  nameController.text,
                                );

                                setState(() {});

                                Navigator.pop(context);
                              },
                              child: Text("Enregistrer"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.edit),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 📊 compteur
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('tache')
                  .where('userId', isEqualTo: user.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return CircularProgressIndicator();
                }

                final count = snapshot.data!.docs.length;

                return Text(
                  "$count tâches",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            Text(
              'Tous',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.primaryColor,
                decorationThickness: 2,
              ),
            ),

            const SizedBox(height: 10),

            // 📋 Liste des tâches
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('tache')
                  .where('userId', isEqualTo: user.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                final taches = snapshot.data!.docs;

                if (taches.isEmpty) {
                  return Text("Aucune tâche");
                }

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
                        Navigator.pushNamed(context, '/task',
                          arguments: {'id': doc.id, 'data': data}
                        );
                      },
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
