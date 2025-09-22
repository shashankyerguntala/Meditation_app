import 'package:flutter/material.dart';

class CategoryChips extends StatelessWidget {
  final String title;
  final IconData icon;

  const CategoryChips({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color.fromARGB(55, 255, 255, 255),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.white),
          const SizedBox(width: 6),
          Text(title, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
