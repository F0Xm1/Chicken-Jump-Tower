import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/leaderboard/leaderboard_cubit.dart';
import 'package:test_task/cubits/levels/levels_cubit.dart';
import 'package:test_task/cubits/profile/profile_cubit.dart';
import 'package:test_task/cubits/shop/shop_cubit.dart';
import 'package:test_task/game/game_logic.dart';
import 'package:test_task/navigation/app_routes.dart';

class WinMenu extends StatelessWidget {
  const WinMenu({required this.game, super.key});

  final ChickenGameLogic game;

  static const TextStyle _buttonTextStyle = TextStyle(
    fontFamily: 'RubikMonoOne',
    fontSize: 28,
    color: Colors.white,
    fontWeight: FontWeight.w400,
    decoration: TextDecoration.underline,
    decorationColor: Colors.white,
    decorationThickness: 2,
    shadows: [Shadow(blurRadius: 5)],
  );

  @override
  Widget build(BuildContext context) {
    final currentUsername = context.read<ProfileCubit>().state.username;
    final currentAvatarPath = context
        .read<ShopCubit>()
        .state
        .selectedAvatarPath;

    return Center(
      child: ColoredBox(
        color: Colors.black.withValues(alpha: 0.8),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'YOU WIN!',
                style: TextStyle(
                  fontFamily: 'RubikMonoOne',
                  fontSize: 48,
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.w900,
                  shadows: [Shadow(blurRadius: 10)],
                ),
              ),
              const SizedBox(height: 30),

              Text(
                'SCORE: ${game.currentScore}',
                style: const TextStyle(
                  fontFamily: 'RubikMonoOne',
                  fontSize: 32,
                  color: Colors.yellow,
                  fontWeight: FontWeight.w400,
                  shadows: [Shadow(blurRadius: 8)],
                ),
              ),
              const SizedBox(height: 50),

              GestureDetector(
                onTap: () {
                  context.read<LevelsCubit>().completeLevel(game.levelNum);
                  context.read<LeaderboardCubit>().addNewScore(
                    username: currentUsername,
                    score: game.currentScore,
                    avatarPath: currentAvatarPath,
                  );

                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.levels,
                    (route) => route.isFirst,
                  );

                  game.resumeEngine();
                },
                child: const Text('NEXT', style: _buttonTextStyle),
              ),
              const SizedBox(height: 30),

              GestureDetector(
                onTap: () {
                  context.read<LevelsCubit>().completeLevel(game.levelNum);
                  context.read<LeaderboardCubit>().addNewScore(
                    username: currentUsername,
                    score: game.currentScore,
                    avatarPath: currentAvatarPath,
                  );

                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.home,
                    (route) => route.isFirst,
                  );

                  game.resumeEngine();
                },
                child: const Text('HOME', style: _buttonTextStyle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
