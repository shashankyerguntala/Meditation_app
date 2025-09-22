import 'dart:io';

import 'package:assignment_10/domain/entity/song_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class MusicPlayerScreen extends StatefulWidget {
  final SongEntity song;

  const MusicPlayerScreen({super.key, required this.song});

  @override
  State<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends State<MusicPlayerScreen> {
  late AudioPlayer player;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    init();
  }

  Future<void> init() async {
    try {
      await player.setAsset(widget.song.url);
      player.play();
    } catch (e) {
      debugPrint("Error loading audio: $e");
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  Future<bool> requestPermission() async {
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  Future<void> downloadAudio() async {
    final granted = await requestPermission();
    if (!granted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Storage permission denied')),
      );
      return;
    }

    final file = File(widget.song.url);

    Directory? downloadsDir;
    if (Platform.isAndroid) {
      downloadsDir = await getExternalStorageDirectory();
    }

    if (downloadsDir == null) return;

    final newPath = '${widget.song.title}.mp3';
    await file.copy(newPath);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Downloaded to $newPath')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: const [
              Color.fromARGB(255, 255, 247, 225),
              Color.fromARGB(255, 255, 210, 49),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              AppBar(
                leading: IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.close, size: 28),
                  ),
                ),
                backgroundColor: const Color.fromARGB(255, 255, 242, 205),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: CircleAvatar(
                      backgroundColor: Color(0xffB6B8BF),

                      child: Icon(
                        Icons.favorite_outline,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: downloadAudio,
                    icon: CircleAvatar(
                      backgroundColor: Color(0xffB6B8BF),
                      child: Icon(
                        Icons.download_rounded,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 180),
              Text(
                widget.song.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(widget.song.artist, style: const TextStyle(fontSize: 18)),

              const SizedBox(height: 40),

              StreamBuilder<Duration>(
                stream: player.positionStream,
                builder: (context, snapshot) {
                  final position = snapshot.data ?? Duration.zero;
                  final total = player.duration ?? Duration.zero;

                  return Column(
                    children: [
                      Slider(
                        activeColor: Color(0xff3F414E),
                        value: position.inSeconds.toDouble(),
                        max: total.inSeconds.toDouble() > 0
                            ? total.inSeconds.toDouble()
                            : 1,
                        onChanged: (value) {
                          player.seek(Duration(seconds: value.toInt()));
                        },
                      ),
                      Text(
                        "${formatDuration(position)} / ${formatDuration(total)}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.replay_10,
                      size: 40,
                      color: Color.fromARGB(255, 117, 117, 117),
                    ),
                    onPressed: () async {
                      final currentPosition = player.position;
                      final newPosition =
                          currentPosition - const Duration(seconds: 10);

                      player.seek(
                        newPosition < Duration.zero
                            ? Duration.zero
                            : newPosition,
                      );
                    },
                  ),

                  const SizedBox(width: 24),

                  StreamBuilder<PlayerState>(
                    stream: player.playerStateStream,
                    builder: (context, snapshot) {
                      final playing = snapshot.data?.playing ?? false;
                      if (playing) {
                        return IconButton(
                          icon: const Icon(
                            Icons.pause_circle,
                            size: 80,
                            color: Color(0xff3F414E),
                          ),
                          onPressed: () => player.pause(),
                        );
                      } else {
                        return IconButton(
                          icon: const Icon(
                            Icons.play_circle,
                            size: 80,
                            color: Color(0xff3F414E),
                          ),
                          onPressed: () => player.play(),
                        );
                      }
                    },
                  ),

                  const SizedBox(width: 24),

                  IconButton(
                    icon: const Icon(
                      Icons.forward_10,
                      size: 40,
                      color: Color.fromARGB(255, 117, 117, 117),
                    ),
                    onPressed: () async {
                      final currentPosition = player.position;
                      final total = player.duration ?? Duration.zero;
                      final newPosition =
                          currentPosition + const Duration(seconds: 10);

                      player.seek(newPosition > total ? total : newPosition);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }
}
