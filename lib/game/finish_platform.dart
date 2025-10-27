import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:test_task/game/game_logic.dart';

class FinishPlatform extends SpriteComponent
    with CollisionCallbacks, HasGameReference<ChickenGameLogic> {
  FinishPlatform({required Vector2 position, required Vector2 size})
    : super(position: position, size: size, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    try {
      sprite = await game.loadSprite('fire_wall1.png');
    } catch (e) {
      paint = Paint()..color = Colors.yellowAccent;
    }

    await add(RectangleHitbox());
  }
}
