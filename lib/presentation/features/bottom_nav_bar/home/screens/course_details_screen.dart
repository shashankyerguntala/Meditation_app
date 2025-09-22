import 'package:assignment_10/data/data_sources/music_data_sources.dart';
import 'package:assignment_10/domain/entity/course_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CourseDetailsScreen extends StatelessWidget {
  final Course course;
  CourseDetailsScreen({super.key, required this.course});

  final musicData = MusicDataSources();

  @override
  Widget build(BuildContext context) {
    final tracks = musicData.songs;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            children: [
              SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.asset('assets/sunrise.png', fit: BoxFit.cover),
              ),
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const CircleAvatar(
                        backgroundColor: Color.fromARGB(127, 182, 184, 191),
                        child: Icon(Icons.close, size: 28, color: Colors.white),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const CircleAvatar(
                            backgroundColor: Color.fromARGB(135, 182, 184, 191),
                            child: Icon(
                              Icons.favorite_outline,
                              size: 28,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const CircleAvatar(
                            backgroundColor: Color.fromARGB(139, 182, 184, 191),
                            child: Icon(
                              Icons.download_rounded,
                              size: 28,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'COURSE',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[500],
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Ease the mind into a restful night\'s sleep with these deep, ambient tones.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.favorite,
                            color: Colors.pink[300],
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '24,234 Favorites',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 32),
                      Row(
                        children: [
                          Icon(
                            Icons.headphones,
                            color: Colors.blue[300],
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '34,234 Listening',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'Songs',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Expanded(
                    child: ListView.builder(
                      itemCount: tracks.length,
                      itemBuilder: (context, index) {
                        final track = tracks[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.music_note,
                                  color: Colors.black,
                                  size: 24,
                                ),
                              ),

                              const SizedBox(width: 16),

                              Text(
                                track.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2D3748),
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  context.push(
                                    '/musicPlayerScreen',
                                    extra: track,
                                  );
                                },
                                icon: Icon(Icons.play_arrow),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
