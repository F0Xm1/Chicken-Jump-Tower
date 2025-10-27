import 'dart:math';

import 'package:flame/components.dart';
import 'package:test_task/game/egg.dart';
import 'package:test_task/game/finish_platform.dart';
import 'package:test_task/game/game_logic.dart';
import 'package:test_task/game/platform.dart';

class LevelManager extends Component with HasGameReference<ChickenGameLogic> {
  LevelManager({required this.levelNum});

  final int levelNum;
  late final int _platformCount = 20 + levelNum * 5;
  late final double _platformVerticalSpacing = 135.0 + levelNum * 1.0;
  late final double _platformWidth = 100.0 - levelNum * 3.0;
  final double _platformHeight = 30;

  double get platformHeight => _platformHeight;
  final Random _random = Random();
  final double _eggSpawnProbability = 0.5;
  final List<String> _eggImagePaths = List.generate(
    12,
    (index) => 'egg_${index + 1}.png',
  );

  List<Component> generateLevelComponents() {
    final double maxHorizontalJumpDistance = game.size.x * 0.4;
    game.platforms.clear();
    double currentY = game.size.y - 150;
    final List<Component> componentsToAdd = [];
    double lastPlatformX = game.size.x / 2;

    for (int i = 0; i < _platformCount; i++) {
      double minX = max(
        game.size.x * 0.05,
        lastPlatformX - maxHorizontalJumpDistance,
      );
      double maxX = min(
        game.size.x * 0.95 - _platformWidth,
        lastPlatformX + maxHorizontalJumpDistance,
      );
      if (minX > maxX) {
        minX = game.size.x * 0.05;
        maxX = game.size.x * 0.95 - _platformWidth;
      }
      final double randomX = minX + _random.nextDouble() * (maxX - minX);

      final platformPosition = Vector2(randomX + _platformWidth / 2, currentY);
      final platformSize = Vector2(_platformWidth, _platformHeight);

      final platform = Platform(position: platformPosition, size: platformSize);
      componentsToAdd.add(platform);
      game.platforms.add(platform);
      lastPlatformX = platform.position.x;

      if (i > 0 && _random.nextDouble() < _eggSpawnProbability) {
        final randomEggIndex = _random.nextInt(_eggImagePaths.length);
        final eggImagePath = _eggImagePaths[randomEggIndex];
        final int eggValue = (eggImagePath == 'egg_6.png') ? 200 : 50;
        final egg = Egg(
          position: Vector2(
            platform.position.x,
            platform.position.y - (_platformHeight / 2) - 20,
          ),
          imagePath: eggImagePath,
          value: eggValue,
        );
        componentsToAdd.add(egg);
      }
      currentY -= _platformVerticalSpacing;
    }

    final finishPlatform = FinishPlatform(
      position: Vector2(
        game.size.x / 2,
        currentY - _platformVerticalSpacing / 2,
      ),
      size: Vector2(_platformWidth * 1.5, _platformWidth * 1.5),
    );
    componentsToAdd.add(finishPlatform);

    return componentsToAdd;
  }

  void generateInitialLevel() {
    game.world.removeAll(game.world.children.whereType<Platform>());
    game.world.removeAll(game.world.children.whereType<Egg>());
    game.world.removeAll(game.world.children.whereType<FinishPlatform>());

    final components = generateLevelComponents();
    game.world.addAll(components);
  }

  void resetLevel() {
    generateInitialLevel();
  }
}
