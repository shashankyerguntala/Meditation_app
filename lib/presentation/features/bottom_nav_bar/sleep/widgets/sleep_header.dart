import 'package:flutter/material.dart';

class SleepHeader extends StatelessWidget {
  const SleepHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: const [
          Icon(Icons.nightlight_round, color: Colors.white, size: 40),
          SizedBox(height: 12),
          Text(
            "Sleep Stories",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Soothing bedtime stories to help you fall\ninto a deep and natural sleep",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
