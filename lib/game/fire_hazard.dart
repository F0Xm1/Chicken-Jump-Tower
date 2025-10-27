import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:test_task/game/game_logic.dart';

class FireHazard extends SpriteComponent
    with CollisionCallbacks, HasGameReference<ChickenGameLogic> {

  FireHazard({required Vector2 position})
      : super(
    position: position,
    size: Vector2(80, 25),
    anchor: Anchor.center,
  );

  @override
  Future<void> onLoad() async {
    sprite = await game.loadSprite('fire.png');
    await add(RectangleHitbox());
  }
}
