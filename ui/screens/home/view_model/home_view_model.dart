import 'package:advance_flutter/w7/ui/states/player_state.dart';
import 'package:advance_flutter/w7/data/repositories/songs/song_repository.dart';
import 'package:advance_flutter/w7/data/repositories/songs/user_history_repository.dart';
import 'package:advance_flutter/w7/model/songs/song.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required SongRepository songRepository,
    required UserHistoryRepository userHistoryRepository,
    required PlayerState playerState,
  }) : _songRepository = songRepository,
       _userHistoryRepository = userHistoryRepository,
       _playerState = playerState {
    init();
  }
  final SongRepository _songRepository;
  final UserHistoryRepository _userHistoryRepository;
  final PlayerState _playerState;

  List<Song> _songs = [];
  List<Song> _recentSongs = [];

  List<Song> get recentSongs => _recentSongs;
  List<Song> get recommendedSongs => _songs;

  void init() {
    _songs = _songRepository.fetchSongs();
    _refreshRecentSongs();
    _playerState.addListener(() {
      notifyListeners();
    });
    notifyListeners();
  }

  void _refreshRecentSongs() {
    _recentSongs = _songs
        .where((s) => _userHistoryRepository.recentSongs.contains(s.id))
        .toList();
    notifyListeners();
  }

  void play(Song song) {
    _playerState.start(song);
    _userHistoryRepository.addSong(song.id);
    _refreshRecentSongs();
  }

  void stop() {
    _playerState.stop();
  }

  bool isPlaying(Song song) {
    return _playerState.currentSong?.id == song.id;
  }
}
