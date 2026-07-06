import 'package:flutter/material.dart';

class Input extends StatelessWidget {
  // final String label;
  final String info;
  final TextEditingController? controller;
  const Input({super.key,  required this.info, this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: TextFormField(
        controller: controller,
        style: TextStyle(fontSize: 15),
        decoration: InputDecoration(
          // label: Text(label),
          hintText: info,
          // border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Entrez votre  $info';
          }
          return null;
        },
      ),
    );
  }
}
