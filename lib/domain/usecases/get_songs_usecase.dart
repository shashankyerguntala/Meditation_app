import 'package:assignment_10/data/repository_impl/song_repo_impl.dart';
import 'package:assignment_10/domain/entity/song_entity.dart';
import 'package:assignment_10/domain/repository/song_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetSongsUseCase {
  final SongRepository repository;

  GetSongsUseCase({required this.repository});

  Future<List<SongEntity>> call() async {
    return await repository.getSongs();
  }
}

final getSongsUseCaseProvider = Provider<GetSongsUseCase>((ref) {
  final repository = ref.watch(songRepositoryProvider);
  return GetSongsUseCase(repository: repository);
});
