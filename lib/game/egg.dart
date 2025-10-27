import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:test_task/game/game_logic.dart';

class Egg extends SpriteComponent
    with CollisionCallbacks, HasGameReference<ChickenGameLogic> {
  final int value;


  Egg({
    required Vector2 position,
    required String imagePath,
    required this.value,
  }) : super(position: position, size: Vector2(32, 40), anchor: Anchor.center) {
    _imagePath = imagePath;
  }

  late final String _imagePath;

  @override
  Future<void> onLoad() async {
    sprite = await game.loadSprite(_imagePath);
    await add(RectangleHitbox());
  }
}
