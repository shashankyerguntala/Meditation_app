import 'package:assignment_10/data/data_sources/music_data_sources.dart';
import 'package:assignment_10/domain/entity/song_entity.dart';
import 'package:assignment_10/domain/repository/song_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SongRepositoryImpl implements SongRepository {
  final MusicDataSources musicDataSources;

  SongRepositoryImpl({required this.musicDataSources});

  @override
  Future<List<SongEntity>> getSongs() async {
    return musicDataSources.songs;
  }
}

final songRepositoryProvider = Provider<SongRepository>((ref) {
  final dataSource = ref.watch(musicDataSourcesProvider);
  return SongRepositoryImpl(musicDataSources: dataSource);
});
