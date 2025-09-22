import 'package:assignment_10/presentation/features/bottom_nav_bar/sleep/widgets/category_list.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/sleep/widgets/feature_cards.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/sleep/widgets/sleep_header.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/sleep/widgets/story_grid.dart';
import 'package:flutter/material.dart';

class SleepScreen extends StatelessWidget {
  const SleepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 0, 7, 58),
            Color.fromARGB(255, 45, 43, 83),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24),
            SleepHeader(),
            SizedBox(height: 24),
            CategoryList(),
            SizedBox(height: 20),
            FeaturedCard(),
            SizedBox(height: 20),
            Expanded(child: StoryGrid()),
          ],
        ),
      ),
    );
  }
}
