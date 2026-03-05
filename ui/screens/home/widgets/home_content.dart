import 'package:advance_flutter/w7/model/songs/song.dart';
import 'package:advance_flutter/w7/ui/states/settings_state.dart';
import 'package:advance_flutter/w7/ui/theme/theme.dart';
import 'package:advance_flutter/w7/ui/screens/home/view_model/home_view_model.dart';
import 'package:advance_flutter/w7/ui/screens/library/widgets/library_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();
    final settingsState = context.watch<AppSettingsState>();
    List<Song> recentSongs = viewModel.recentSongs;
    List<Song> recommendedSongs = viewModel.recommendedSongs;

    return Container(
      color: settingsState.theme.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Text("Home", style: AppTextStyles.heading),

          SizedBox(height: 50),
          Text("Your recent Songs", style: AppTextStyles.body),
          Expanded(
            child: ListView.builder(
              itemCount: recentSongs.length,
              itemBuilder: (context, index) => SongTile(
                song: recentSongs[index],
                isPlaying: viewModel.isPlaying(recentSongs[index]),
                onTap: () {
                  viewModel.isPlaying(recentSongs[index])
                      ? viewModel.stop()
                      : viewModel.play(recentSongs[index]);
                },
              ),
            ),
          ),
          Text("You might also like", style: AppTextStyles.body),
          Expanded(
            child: ListView.builder(
              itemCount: recommendedSongs.length,
              itemBuilder: (context, index) => SongTile(
                song: recommendedSongs[index],
                isPlaying: viewModel.isPlaying(recommendedSongs[index]),
                onTap: () {
                  viewModel.isPlaying(recommendedSongs[index])
                      ? viewModel.stop()
                      : viewModel.play(recommendedSongs[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
