import 'package:assignment_10/presentation/features/bottom_nav_bar/home/providers/home_notifier.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/home/providers/home_states.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/home/widgets/course_card.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/home/widgets/daily_thought_banner.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/home/widgets/recommended_card.dart';
import 'package:assignment_10/presentation/features/login/providers/login_notifier.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(homeNotifierProvider.notifier).fetchCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeNotifierProvider);
    final userName = FirebaseAuth.instance.currentUser?.displayName ?? '';

    if (state is HomeLoading || state is HomeInitial) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (state is HomeError) {
      return Scaffold(
        body: Center(
          child: Text(
            'Error: ${state.message}',
            style: const TextStyle(fontSize: 16, color: Colors.red),
          ),
        ),
      );
    }

    if (state is HomeLoaded) {
      return SafeArea(
        child: Scaffold(
          backgroundColor: const Color(0xFFF0FBF9),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        ref.read(loginNotifierProvider.notifier).logout();
                        context.go('/signin');
                      },
                      child: Icon(Icons.exit_to_app),
                    ),
                    SizedBox(width: 80),
                    const Text(
                      'S i l e n t ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Image.asset('assets/logo.png', height: 24),
                    const SizedBox(width: 10),
                    const Text(
                      ' M o o n',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                Text(
                  "Good Morning, $userName",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "We Wish you have a good day",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 24),

                SizedBox(
                  height: 280,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.courses.length,
                    separatorBuilder: (context, child) =>
                        const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      return CourseCard(course: state.courses[index]);
                    },
                  ),
                ),
                const SizedBox(height: 16),

                const DailyThoughtBanner(),

                const SizedBox(height: 24),
                const Text(
                  "Recommended for you",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                SizedBox(
                  height: 190,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.courses.length,
                    separatorBuilder: (context, child) =>
                        const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      return RecommendedCard(course: state.courses[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
