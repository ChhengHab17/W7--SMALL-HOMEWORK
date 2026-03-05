import 'package:advance_flutter/w7/ui/screens/home/widgets/home_content.dart';
import 'package:advance_flutter/w7/ui/states/player_state.dart';
import 'package:advance_flutter/w7/data/repositories/songs/song_repository.dart';
import 'package:advance_flutter/w7/data/repositories/songs/user_history_repository.dart';
import 'package:advance_flutter/w7/ui/screens/home/view_model/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final songRepository = context.read<SongRepository>();
    final historyRepository = context.read<UserHistoryRepository>();
    final playerState = context.read<PlayerState>();

    return ChangeNotifierProvider<HomeViewModel>(
      create: (_) => HomeViewModel(
        songRepository: songRepository,
        userHistoryRepository: historyRepository,
        playerState: playerState,
      ),
      child: const HomeContent(),
    );
  }
}
