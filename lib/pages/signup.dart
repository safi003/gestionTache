import 'package:flutter/material.dart';
import 'package:myapp/theme/colors.dart';
import 'package:myapp/widget/input.dart';
import 'package:myapp/widget/button.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  // Controllers déplacés ici dans l'état
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    // Toujours disposer des controllers pour éviter les fuites mémoire
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 330,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        "assets/images/bac3.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 70,
                      right: 10,
                      child: Image.asset(
                        'assets/images/notepad.png',
                        width: 200,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                child: Column(
                  children: [
                    Text(
                      'Cree un Compte Utilisateur',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Input(info: 'Nom & Prenom', controller: nameController),
                    Input(info: 'Email', controller: emailController),
                    Input(info: 'Password', controller: passwordController),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Vous avez deja un compte? '),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/login');
                          },
                          child: Text(
                            'Se Connecter',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                    Button(
                      text: 'Créer Un Compte',
                      onPressed: () async {
                        try {
                          final credential = await FirebaseAuth.instance
                              .createUserWithEmailAndPassword(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          );

                          // Optionnel : mettre à jour le displayName
                          await credential.user
                              ?.updateDisplayName(nameController.text.trim());

                          // Naviguer vers l'écran principal
                          Navigator.pushNamed(context, '/accueil');
                        } on FirebaseAuthException catch (e) {
                          String message = '';
                          if (e.code == 'weak-password') {
                            message = 'Le mot de passe est trop faible.';
                          } else if (e.code == 'email-already-in-use') {
                            message = 'Cet email est déjà utilisé.';
                          } else {
                            message = e.message ?? 'Erreur inconnue';
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(message)),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Erreur : $e')),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}