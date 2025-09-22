import 'package:assignment_10/domain/entity/song_entity.dart';

abstract class SongRepository {
  Future<List<SongEntity>> getSongs();
}