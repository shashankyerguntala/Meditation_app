import 'package:assignment_10/domain/entity/song_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MusicDataSources {
  final List<SongEntity> songs = [
    SongEntity(
      id: 1,
      title: "Chalo Chalein",
      artist: "Ritviz Ft.Seedhe Maut",
      url: "assets/music/Chalo Chalein.mp3",
    ),
    SongEntity(
      id: 2,
      title: "Apocalypse",
      artist: "Cigarettes After Sex",
      url: "assets/music/apocalypse.mp3",
    ),
    SongEntity(
      id: 3,
      title: "Dooriyan",
      artist: "Mohit Chauhan",
      url: "assets/music/Dooriyan.mp3",
    ),
    SongEntity(
      id: 4,
      title: "Attack on Titan Theme",
      artist: "Hiroyuki Sawano",
      url: "assets/music/AttackOnTitan.mp3",
    ),
    SongEntity(
      id: 5,
      title: "River Flows in You",
      artist: "Yiruma",
      url: "assets/music/RiverFlowsInYou.mp3",
    ),
  ];
}

final musicDataSourcesProvider = Provider<MusicDataSources>((ref) {
  return MusicDataSources();
});
