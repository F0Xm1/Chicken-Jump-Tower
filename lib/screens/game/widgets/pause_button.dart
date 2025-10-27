import 'package:flutter/material.dart';
import 'package:test_task/game/game_logic.dart';
import 'package:test_task/widgets/custom_button.dart';

class PauseButton extends StatelessWidget {
  const PauseButton({required this.game, super.key});

  final ChickenGameLogic game;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      right: 20,
      child: CustomButton(
        imagePath: 'assets/images/pause.png',
        width: 50,
        height: 50,
        onPressed: () {
          game.pauseEngine();
          game.overlays.add('PauseMenu');
        },
      ),
    );
  }
}
