import 'package:assignment_10/presentation/features/bottom_nav_bar/meditate/widgets/category_chips.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/meditate/widgets/daily_calm_card.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/meditate/widgets/grid_cards.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/meditate/widgets/header.dart';
import 'package:flutter/material.dart';

class MeditateScreen extends StatelessWidget {
  const MeditateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            SizedBox(height: 24),
            HeaderSection(),
            SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CategoryChip(title: 'All', icon: Icons.add),
                    CategoryChip(title: 'My', icon: Icons.favorite_outline),
                    CategoryChip(
                      title: 'Anxious',
                      icon: Icons.sentiment_dissatisfied_outlined,
                    ),
                    CategoryChip(title: 'Sleep', icon: Icons.bedtime_outlined),
                    CategoryChip(
                      title: 'Kids',
                      icon: Icons.child_friendly_outlined,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            DailyCalmCard(
              title: 'Daily Calm',
              subtitle: 'APR 30 • PAUSE PRACTICE',
            ),
            SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: GridCards(),
            ),
          ],
        ),
      ),
    );
  }
}
