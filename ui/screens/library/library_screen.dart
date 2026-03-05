import 'package:advance_flutter/w7/ui/screens/library/view_model/library_view_model.dart';
import 'package:advance_flutter/w7/ui/screens/library/widgets/library_content.dart';
import 'package:advance_flutter/w7/data/repositories/songs/user_history_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/songs/song_repository.dart';
import '../../states/player_state.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1- Read the globbal song repository
    SongRepository songRepository = context.read<SongRepository>();
    // 3 - Watch the globbal player state
    PlayerState playerState = context.watch<PlayerState>();
    UserHistoryRepository userHistoryRepository = context.read<UserHistoryRepository>();

    return ChangeNotifierProvider<LibraryViewModel>(
      create: (context) => LibraryViewModel(
        songRepository: songRepository,
        playerState: playerState,
        userHistoryRepository: userHistoryRepository,
      ),
      child: LibraryContent(),
    );
  }
}
