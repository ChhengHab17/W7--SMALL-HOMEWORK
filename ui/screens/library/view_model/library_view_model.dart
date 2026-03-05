import 'package:advance_flutter/w7/ui/states/player_state.dart';
import 'package:advance_flutter/w7/data/repositories/songs/song_repository.dart';
import 'package:advance_flutter/w7/data/repositories/songs/user_history_repository.dart';
import 'package:advance_flutter/w7/model/songs/song.dart';
import 'package:flutter/material.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository _songRepository;
  final PlayerState _playerState;
  final UserHistoryRepository _userHistoryRepository;
  List<Song> _songs = [];

  LibraryViewModel({
    required SongRepository songRepository,
    required PlayerState playerState,
    required UserHistoryRepository userHistoryRepository,
  }) : _songRepository = songRepository,
       _playerState = playerState,
       _userHistoryRepository = userHistoryRepository {
    init();
  }
  List<Song> get songs => _songs;

  void init() {
    _songs = _songRepository.fetchSongs();
    _playerState.addListener(notifyListeners);
    notifyListeners();
  }


  void play(Song song) {
    _playerState.start(song);
    _userHistoryRepository.addSong(song.id);
    notifyListeners();
  }

  void stop() {
    _playerState.stop();
  }

  bool isPlaying(Song song) {
    return _playerState.currentSong?.id == song.id;
  }
}
