import 'package:assignment_10/presentation/features/bottom_nav_bar/meditate/widgets/mediatation_cards.dart';
import 'package:flutter/material.dart';

class GridCards extends StatelessWidget {
  const GridCards({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.0,
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        MeditationCard(
          title: '7 Days of Calm',
          color1: Color(0xFF7C9FE8),
          color2: Color(0xFF4F73D9),
          imgUrl: 'assets/7_days_calm.png',
        ),
        MeditationCard(
          title: 'Anxiety Release',
          color1: Color(0xFFF5C061),
          color2: Color(0xFFE89A3C),
          imgUrl: 'assets/nature.png',
        ),
        MeditationCard(
          title: 'Nature Sounds',
          color1: Color(0xFFB8E6B8),
          color2: Color(0xFF7DD87D),
          imgUrl: 'assets/nature.png',
        ),
        MeditationCard(
          title: 'Sleep Stories',
          color1: Color(0xFFE89A3C),
          color2: Color(0xFFF5C061),
          imgUrl: 'assets/7_days_calm.png',
        ),
      ],
    );
  }
}
