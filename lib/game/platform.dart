import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:test_task/game/game_logic.dart';

class Platform extends SpriteComponent
    with CollisionCallbacks, HasGameReference<ChickenGameLogic> {
  Platform({
    required Vector2 position,
    required Vector2 size,
  }) : super(position: position, size: size, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    sprite = await game.loadSprite('rectangle_4.png');

    await add(
      RectangleHitbox(
        size: Vector2(size.x, size.y * 0.1),
        position: Vector2(0, 0),
      ),
    );
  }
}
