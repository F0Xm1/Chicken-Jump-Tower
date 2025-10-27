import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:test_task/game/game_logic.dart';

class BadPlatform extends SpriteComponent
    with CollisionCallbacks, HasGameReference<ChickenGameLogic> {
  BadPlatform({required Vector2 position, required Vector2 size})
    : super(position: position, size: size, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    sprite = await game.loadSprite('fire.png');

    await add(
      RectangleHitbox(
        size: Vector2(size.x * 0.8, size.y * 0.5),
        position: Vector2(size.x * 0.1, size.y * 0.25),
      ),
    );
  }
}
