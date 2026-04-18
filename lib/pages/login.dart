import 'package:flutter/material.dart';
import 'package:myapp/theme/colors.dart';
import 'package:myapp/widget/input.dart';
import 'package:myapp/widget/button.dart';
import 'package:sign_in_button/sign_in_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final GoogleSignIn googleSignIn = GoogleSignIn.instance;
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  Future<UserCredential> signInWithGoogle() async {

  final GoogleSignInAccount googleUser =
      await googleSignIn.authenticate();

  final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

  final credential = GoogleAuthProvider.credential(
    idToken: googleAuth.idToken,
  );

  return await firebaseAuth.signInWithCredential(credential);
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
              Expanded(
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
                        "assets/images/notepad.png",
                        width: 200,
                      ),
                    ),
                  ],
                ),
              ),

              /// FORMULAIRE
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 20,
                ),
                child: Form(
                  child: Column(
                    children: [
                      Text(
                        'Connexion',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),

                      Input(info: 'Email'),
                      Input(info: 'Password'),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Vous n'avez pas de compte ?"),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/signup');
                            },
                            child: Text(
                              'Inscrivez-vous',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      Button(text: 'Se Connecter', onPressed: () {}),

                      SizedBox(height: 10),

                      Text('ou'),

                      SizedBox(height: 10),

                      SignInButton(Buttons.google, 
                      onPressed: () async{
                        try{
                          await signInWithGoogle();
                          Navigator.pushNamed(context, '/home');
                        } catch(e){
                          print(e);
                        }
                      }
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
