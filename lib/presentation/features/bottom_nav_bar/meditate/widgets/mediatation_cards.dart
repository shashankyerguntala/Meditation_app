import 'package:flutter/material.dart';

class MeditationCard extends StatelessWidget {
  final String title;
  final Color color1;
  final Color color2;
  final String imgUrl;
  const MeditationCard({
    super.key,
    required this.title,
    required this.color1,
    required this.color2,
    required this.imgUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color1, color2],
        ),
      ),
      child: Stack(
        children: [
          Image(
            image: AssetImage(imgUrl),
            fit: BoxFit.fill,
            height: 220,
            width: 210,
          ),

          Positioned(
            bottom: 15,
            left: 10,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
