import 'package:assignment_10/presentation/features/bottom_nav_bar/music/providers/music_notifier.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/music/providers/music_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MusicScreen extends ConsumerWidget {
  const MusicScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(musicNotifierProvider.notifier).fetchSongs();
    });

    final musicState = ref.watch(musicNotifierProvider);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 245, 214),
      body: musicStateBuilder(context, musicState),
    );
  }

  Widget musicStateBuilder(BuildContext context, MusicState state) {
    if (state is MusicInitial || state is MusicLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is MusicLoaded) {
      final songs = state.songs;
      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: songs.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final song = songs[index];
          return ListTile(
            leading: const Icon(Icons.music_note, color: Colors.blueAccent),
            title: Text(
              song.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(song.artist),
            trailing: const Icon(Icons.play_arrow, color: Colors.black),
            onTap: () {
              context.push('/musicPlayerScreen', extra: song);
            },
          );
        },
      );
    } else if (state is MusicError) {
      return Center(child: Text('Error: ${state.message}'));
    } else {
      return const SizedBox.shrink();
    }
  }
}
