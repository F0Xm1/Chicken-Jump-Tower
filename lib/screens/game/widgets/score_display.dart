import 'package:flutter/material.dart';
import 'package:test_task/game/game_logic.dart';

class ScoreDisplay extends StatelessWidget {
  const ScoreDisplay({required this.game, super.key});

  final ChickenGameLogic game;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      left: 0,
      right: 40,
      child: Center(
        child: ValueListenableBuilder<int>(
          valueListenable: game.scoreNotifier,
          builder: (context, currentScore, child) {
            return Text(
              'Score:$currentScore',
              style: const TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'RubikMonoOne',
                shadows: [Shadow(blurRadius: 5,)],
              ),
            );
          },
        ),
      ),
    );
  }
}
