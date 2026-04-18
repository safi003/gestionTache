import 'package:flutter/material.dart';
import 'package:myapp/models/tache.dart';

class PriorityCircle extends StatelessWidget {
  final Color color;
  final Priorite value;
  final Priorite? selectedPriority;
  final VoidCallback onTap;
  final double width;
  final double height;

  const PriorityCircle({
    super.key,
    required this.color,
    required this.value,
    required this.selectedPriority,
    required this.onTap,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: selectedPriority == value
              ? Border.all(color: Colors.black, width: 3)
              : null,
        ),
      ),
    );
  }
}