// import 'dart:async';
// import 'package:flutter/material.dart';

// class Splascreen extends StatefulWidget {
//   const Splascreen({super.key});

//   @override
//   State<Splascreen> createState() => _SplascreenState();
// }

// class _SplascreenState extends State<Splascreen> {

//   @override
//   void initState() {
//     super.initState();

//     Timer(const Duration(seconds: 2), () {
//       if (mounted) { 
//         Navigator.pushReplacementNamed(context, '/home');
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: Image.asset(
//           'assets/images/notepad.png',
//           width: 200,
//           height: 200,
//         ),
//       ),
//     );
//   }
// }