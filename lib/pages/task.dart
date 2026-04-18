import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:date_field/date_field.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:myapp/theme/colors.dart';
import 'package:myapp/widget/input.dart';
import 'package:myapp/widget/prioriter.dart';
import 'package:myapp/widget/button.dart';

import 'package:myapp/models/tache.dart';
import 'package:myapp/providers/tache_provider.dart';

class Task extends ConsumerStatefulWidget {
  const Task({super.key});

  @override
  ConsumerState<Task> createState() => _TaskState();
}

class _TaskState extends ConsumerState<Task> {
  Map? args;
  bool isEdit = false;
  String? docId;

  final TextEditingController nametacheController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final user = FirebaseAuth.instance.currentUser;
  Priorite? priority;
  DateTime? selectedDate;

  Future ajouterTache() async {
    if (nametacheController.text.isEmpty || selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Remplir tous les champs")));
      return;
    }

    final nouvelleTache = Tache(
      id: DateTime.now().toString(),
      nom: nametacheController.text,
      description: descriptionController.text,
      estComplete: false,
      priorite: priority ?? Priorite.moyenne,
      statut: Statut.enCours,
    );

    // Ajouter dans Riverpod
    ref.read(tacheListProvider.notifier).ajouterTache(nouvelleTache);

    // Ajouter dans Firestore
    await FirebaseFirestore.instance.collection('tache').add({
      'name': nametacheController.text,
      'date': selectedDate,
      'description': descriptionController.text,
      'priority': priority?.name,
      'createdAt': DateTime.now(),
      'userId': user!.uid,
    });

    nametacheController.clear();
    descriptionController.clear();

    setState(() {
      priority = priority;
      selectedDate = null;
    });
  }

  //Pré-remplir les champs
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      args = ModalRoute.of(context)?.settings.arguments as Map?;

      if (args != null) {
        isEdit = true;
        docId = args!['id'];

        final data = args!['data'];

        nametacheController.text = data['name'];
        descriptionController.text = data['description'];
        priority = Priorite.values.firstWhere(
          (e) => e.name == data['priority'],
          orElse: () => Priorite.moyenne,
        );

        selectedDate = (data['date'] as Timestamp?)?.toDate();
        setState(() {});
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tâche',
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
      body:Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Image.asset('assets/images/task.png', height: 150),

          Input(info: 'Nom de la tache', controller: nametacheController),

          const SizedBox(height: 8),

          DateTimeFormField(
            decoration: const InputDecoration(labelText: 'Choisir une Date'),
            onChanged: (DateTime? value) {
              selectedDate = value;
            },
          ),

          const SizedBox(height: 8),

          TextFormField(
            controller: descriptionController,
            minLines: 3,
            maxLines: null,
            decoration: InputDecoration(
              hintText: "Description",
              filled: true,
              fillColor: Colors.grey[200],
            ),
          ),

          const SizedBox(height: 8),

          const Text('Priorité', style: TextStyle(fontWeight: FontWeight.bold)),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              PriorityCircle(
                width: 30,
                height: 30,
                color: AppColors.thirdColor,
                value: Priorite.moyenne,
                selectedPriority: priority,
                onTap: () {
                  setState(() {
                    priority = Priorite.moyenne;
                  });
                },
              ),

              PriorityCircle(
                width: 50,
                height: 50,
                color: AppColors.fourthColor,
                value: Priorite.basse,
                selectedPriority: priority,
                onTap: () {
                  setState(() {
                    priority = Priorite.basse;
                  });
                },
              ),

              PriorityCircle(
                width: 60,
                height: 60,
                color: AppColors.secondaryColor,
                value: Priorite.haute,
                selectedPriority: priority,
                onTap: () {
                  setState(() {
                    priority = Priorite.haute;
                  });
                },
              ),
            ],
          ),

          const Spacer(),

          Button(
            text: isEdit ? 'Modifier la Tache' : 'Créer une Tache',
            onPressed: () async {
              if (isEdit) {
                // ✏️ UPDATE
                await FirebaseFirestore.instance
                    .collection('tache')
                    .doc(docId)
                    .update({
                      'name': nametacheController.text,
                      'description': descriptionController.text,
                      'priority': priority?.name,
                      'date': selectedDate,
                    });
              } else {
                // ➕ ADD
                await ajouterTache();
              }

              Navigator.pop(context);
            },
          ),
        ],
      ),
    ));
  }
}
