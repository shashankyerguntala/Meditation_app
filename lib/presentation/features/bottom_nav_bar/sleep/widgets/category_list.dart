import 'package:assignment_10/presentation/features/bottom_nav_bar/sleep/widgets/category_chips.dart';
import 'package:flutter/material.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: const [
          CategoryChips(title: "All", icon: Icons.grid_view),
          CategoryChips(title: "My", icon: Icons.favorite),
          CategoryChips(title: "Anxious", icon: Icons.sentiment_satisfied),
          CategoryChips(title: "Sleep", icon: Icons.bedtime),
          CategoryChips(title: "Kids", icon: Icons.child_care),
        ],
      ),
    );
  }
}
