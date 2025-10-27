import 'package:flutter/material.dart';
import 'package:test_task/game/game_logic.dart';
import 'package:test_task/navigation/app_routes.dart';

class PauseMenu extends StatelessWidget {
  const PauseMenu({required this.game, super.key});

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

  static const TextStyle _playButtonTextStyle = TextStyle(
    fontFamily: 'RubikMonoOne',
    fontSize: 32,
    color: Colors.white,
    fontWeight: FontWeight.w900,
    letterSpacing: 1.5,
    shadows: [Shadow(blurRadius: 8)],
  );

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = screenWidth * 0.6;

    return Center(
      child: ColoredBox(
        color: Colors.black.withValues(alpha: 0.7),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'PAUSED',
                style: TextStyle(
                  fontFamily: 'RubikMonoOne',
                  fontSize: 48,
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  shadows: [Shadow(blurRadius: 10)],
                ),
              ),
              const SizedBox(height: 50),

              GestureDetector(
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.home,
                        (route) => false,
                  );
                  game.resumeEngine();
                },
                child: const Text('HOME', style: _buttonTextStyle),
              ),
              const SizedBox(height: 30),

              GestureDetector(
                onTap: () {
                  game.overlays.remove('PauseMenu');
                  game.restartGame();
                },
                child: const Text('RESTART', style: _buttonTextStyle),
              ),
              const SizedBox(height: 40),

              GestureDetector(
                onTap: () {
                  game.overlays.remove('PauseMenu');
                  game.resumeEngine();
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/images/rectangle_1.png',
                      width: buttonWidth,
                      fit: BoxFit.contain,
                    ),
                    const Text('PLAY', style: _playButtonTextStyle),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
