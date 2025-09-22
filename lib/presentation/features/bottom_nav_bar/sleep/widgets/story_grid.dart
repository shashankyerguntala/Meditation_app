import 'package:flutter/material.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/sleep/widgets/story_card.dart';

class StoryGrid extends StatelessWidget {
  const StoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: const [
              Expanded(
                child: StoryCard(
                  title: "Night Island",
                  duration: "45 MIN · SLEEP MUSIC",
                  imageUrl: "assets/night_island.png",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StoryCard(
                  title: "Sweet Sleep",
                  duration: "45 MIN · SLEEP MUSIC",
                  imageUrl: "assets/sweet_sleep.png",
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                child: StoryCard(
                  title: "Calm Waves",
                  duration: "45 MIN · SLEEP MUSIC",
                  imageUrl: "assets/sweet_sleep.png",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StoryCard(
                  title: "Dreamy Forest",
                  duration: "45 MIN · SLEEP MUSIC",
                  imageUrl: "assets/night_island.png",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
