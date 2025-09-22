import 'package:assignment_10/core/constants/constants.dart';
import 'package:assignment_10/domain/entity/course_entity.dart';
import 'package:assignment_10/domain/entity/song_entity.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/home/screens/course_details_screen.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/home/screens/home_screen.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/meditate/screens/meditate_screen.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/music/screens/music_player_screen.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/music/screens/music_screen.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/profile/screens/profile_screen.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/sleep/screens/sleep_screen.dart';

import 'package:assignment_10/presentation/features/login/screens/sign_in_screen.dart';
import 'package:assignment_10/presentation/features/login/screens/sign_up_screen.dart';
import 'package:assignment_10/presentation/features/welcome/screens/welcome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/signin',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          final location = state.uri.toString();

          int currentIndex = 0;
          if (location.startsWith('/home')) {
            currentIndex = 0;
          } else if (location.startsWith('/sleep')) {
            currentIndex = 1;
          } else if (location.startsWith('/meditate')) {
            currentIndex = 2;
          } else if (location.startsWith('/music')) {
            currentIndex = 3;
          } else if (location.startsWith('/profile')) {
            currentIndex = 4;
          }

          return Scaffold(
            body: child,
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) {
                switch (index) {
                  case 0:
                    context.go('/home');
                    break;
                  case 1:
                    context.go('/sleep');
                    break;
                  case 2:
                    context.go('/meditate');
                    break;
                  case 3:
                    context.go('/music');
                    break;
                  case 4:
                    context.go('/profile');
                    break;
                }
              },
              items: [
                BottomNavigationBarItem(
                  backgroundColor: const Color.fromARGB(255, 255, 250, 234),
                  icon: const Icon(Icons.home, color: Colors.grey, size: 22),

                  activeIcon: Container(
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Constants.highlightColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(Icons.home, color: Colors.white),
                  ),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  backgroundColor: Color(0xff1F265E),
                  icon: Image.asset('assets/moon.png', width: 28, height: 28),
                  activeIcon: Container(
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Constants.highlightColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Image.asset(
                      'assets/moon.png',
                      width: 24,
                      height: 24,
                      color: Colors.white,
                    ),
                  ),
                  label: "Sleep",
                ),
                BottomNavigationBarItem(
                  backgroundColor: const Color.fromARGB(255, 255, 250, 234),
                  icon: Image.asset(
                    'assets/meditate.png',
                    width: 28,
                    height: 28,
                  ),
                  activeIcon: Container(
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Constants.highlightColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Image.asset(
                      'assets/meditate.png',
                      width: 28,
                      height: 28,
                      color: Colors.white,
                    ),
                  ),
                  label: "Meditate",
                ),
                BottomNavigationBarItem(
                  backgroundColor: const Color.fromARGB(255, 255, 250, 234),
                  icon: Image.asset('assets/music.png', width: 28, height: 28),
                  activeIcon: Container(
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Constants.highlightColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Image.asset(
                      'assets/music.png',
                      width: 28,
                      height: 28,
                      color: Colors.white,
                    ),
                  ),
                  label: "Music",
                ),
                BottomNavigationBarItem(
                  backgroundColor: const Color.fromARGB(255, 255, 250, 234),
                  icon: Image.asset(
                    'assets/profile.png',
                    width: 28,
                    height: 28,
                    color: Colors.grey,
                  ),
                  activeIcon: Container(
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Constants.highlightColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Image.asset(
                      'assets/profile.png',
                      width: 24,
                      height: 24,
                      color: Colors.white,
                    ),
                  ),
                  label: "User",
                ),
              ],
            ),
          );
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/sleep',
            builder: (context, state) => const SleepScreen(),
          ),
          GoRoute(
            path: '/meditate',
            builder: (context, state) => const MeditateScreen(),
          ),
          GoRoute(
            path: '/music',
            builder: (context, state) {
              return MusicScreen();
            },
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      GoRoute(
        path: '/signin',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(path: '/welcome', builder: (context, state) => const Welcome()),
      GoRoute(
        path: '/courseDetails',
        builder: (context, state) {
          final course = state.extra as Course;
          return CourseDetailsScreen(course: course);
        },
      ),
      GoRoute(
        path: '/musicPlayerScreen',
        builder: (context, state) {
          final song = state.extra as SongEntity;
          return MusicPlayerScreen(song: song);
        },
      ),
    ],
  );
});
