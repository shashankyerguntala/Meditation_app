import 'package:assignment_10/domain/entity/song_entity.dart';

abstract class MusicState {}

class MusicInitial extends MusicState {}

class MusicLoading extends MusicState {}

class MusicLoaded extends MusicState {
  final List<SongEntity> songs;
  MusicLoaded(this.songs);
}

class MusicError extends MusicState {
  final String message;
  MusicError(this.message);
}
