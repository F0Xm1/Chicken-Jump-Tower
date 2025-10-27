import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/settings/settings_cubit.dart';
import 'package:test_task/cubits/shop/shop_cubit.dart';
import 'package:test_task/game/game_logic.dart';
import 'package:test_task/screens/game/widgets/lose_menu.dart';
import 'package:test_task/screens/game/widgets/pause_button.dart';
import 'package:test_task/screens/game/widgets/pause_menu.dart';
import 'package:test_task/screens/game/widgets/score_display.dart';
import 'package:test_task/screens/game/widgets/win_menu.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({required this.level, super.key});

  final int level;

  @override
  Widget build(BuildContext context) {
    final selectedAvatarPath = context
        .read<ShopCubit>()
        .state
        .selectedAvatarPath;
    final settingsCubit = context.read<SettingsCubit>();
    void handleScoreIncrease(int amount) {
      context.read<ShopCubit>().addCoins(amount);
    }

    final game = ChickenGameLogic(
      levelNum: level,
      onScoreIncrease: handleScoreIncrease,
      selectedAvatarPath: selectedAvatarPath,
      settingsCubit: settingsCubit,
    );

    return Scaffold(
      body: GameWidget<ChickenGameLogic>(
        game: game,
        overlayBuilderMap: {
          'Score': (context, game) => ScoreDisplay(game: game),
          'PauseButton': (context, game) => PauseButton(game: game),
          'PauseMenu': (context, game) => PauseMenu(game: game),
          'LoseMenu': (context, game) => LoseMenu(game: game),
          'WinMenu': (context, game) => WinMenu(game: game),
        },
        initialActiveOverlays: const ['Score', 'PauseButton'],
      ),
    );
  }
}
