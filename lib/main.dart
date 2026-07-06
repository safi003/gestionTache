import 'package:flutter/material.dart';

import 'package:myapp/pages/acceuil.dart';
import 'package:myapp/pages/home.dart';
import 'package:myapp/pages/home_notification.dart';
import 'package:myapp/pages/homepage.dart';
import 'package:myapp/pages/login.dart';
import 'package:myapp/pages/profil.dart';
import 'package:myapp/pages/signup.dart';
import 'package:myapp/pages/task.dart';
import 'package:myapp/pages/detail_tache.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firebase_options.dart';


// import 'package:myapp/widget/splascreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  
  // tz.initializeTimeZones();
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().initNotifications();
  
  await GoogleSignIn.instance.initialize(
    serverClientId:
        "928242961947-3mjj54je9u7r3dr36j9r2h0qiiou532r.apps.googleusercontent.com",
  );
  runApp(
    const ProviderScope(
      // 👈 IMPORTANT pour Riverpod
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/login',

      routes: {
        // '/': (context) => const Splascreen(),
        // '/homepage': (context) => const Homepage(),
        '/home': (context) => const Home(),
        '/login': (context) => const Login(),
        '/signup': (context) => const Signup(),
        '/accueil': (context) => const Acceuil(),
        '/task': (context) => const Task(),
        '/profil': (context) => const Profil(),
        // '/detail': (context) => const DetailTache(),
      },
    );
  }
}
