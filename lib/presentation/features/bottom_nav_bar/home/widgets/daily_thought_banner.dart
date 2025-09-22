import 'package:assignment_10/domain/entity/course_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DailyThoughtBanner extends StatelessWidget {
  const DailyThoughtBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 9, 78, 138),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Daily Thought",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "MEDITATION • 3-10 Min",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
          const Spacer(),

          GestureDetector(
            onTap: () {
              context.push(
                '/courseDetails',
                extra: Course(
                  title: 'Daily Thought',
                  description:
                      'Short reflections and mindful practices to set a positive tone for each day ',
                ),
              );
            },
            child: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.play_arrow,
                color: Color.fromARGB(255, 8, 38, 101),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
