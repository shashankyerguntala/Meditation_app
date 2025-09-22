import 'package:assignment_10/domain/usecases/get_songs_usecase.dart';
import 'package:assignment_10/presentation/features/bottom_nav_bar/music/providers/music_states.dart';

import 'package:riverpod/legacy.dart';

class MusicNotifier extends StateNotifier<MusicState> {
  final GetSongsUseCase getSongsUseCase;

  MusicNotifier({required this.getSongsUseCase}) : super(MusicInitial());

  Future<void> fetchSongs() async {
    try {
      state = MusicLoading();
      final songs = await getSongsUseCase();
      state = MusicLoaded(songs);
    } catch (e) {
      state = MusicError(e.toString());
    }
  }
}
final musicNotifierProvider = StateNotifierProvider<MusicNotifier, MusicState>((ref) {
  final getSongsUseCase = ref.watch(getSongsUseCaseProvider); 
  return MusicNotifier(getSongsUseCase: getSongsUseCase);
});