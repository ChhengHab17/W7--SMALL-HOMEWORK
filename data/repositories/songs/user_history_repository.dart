class UserHistoryRepository {
  final List<String> _recentSongs = [];

  List<String> get recentSongs => _recentSongs;

  void addSong(String songId) {
    if (songId.isEmpty || _recentSongs.contains(songId)) return;
    _recentSongs.insert(0, songId);
  }
}
