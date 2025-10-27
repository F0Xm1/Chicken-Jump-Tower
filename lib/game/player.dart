import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:test_task/game/egg.dart';
import 'package:test_task/game/finish_platform.dart';
import 'package:test_task/game/game_logic.dart';
import 'package:test_task/game/platform.dart';

class Player extends SpriteAnimationComponent
    with HasGameReference<ChickenGameLogic>, CollisionCallbacks {
  final String avatarPath;

  Player({required this.avatarPath})
    : super(size: Vector2(64, 64), anchor: Anchor.center);

  final Vector2 _velocity = Vector2.zero();
  final double _gravity = 980;
  final double _jumpForce = 550;
  bool _isOnPlatform = false;
  final double _horizontalSpeed = 350;
  double _moveDirection = 0;
  bool _hasFallen = false;

  @override
  Future<void> onLoad() async {
    final String cleanPath = avatarPath.replaceFirst('assets/images/', '');
    final sprite = await game.loadSprite(cleanPath);
    animation = SpriteAnimation.fromFrameData(
      sprite.image,
      SpriteAnimationData.sequenced(
        amount: 1,
        stepTime: 1,
        textureSize: Vector2(
          sprite.image.width.toDouble(),
          sprite.image.height.toDouble(),
        ),
      ),
    );
    await add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    if (_hasFallen) return;
    super.update(dt);

    _velocity.y += _gravity * dt;

    if (_isOnPlatform) {
      _velocity.y = -_jumpForce;
      _isOnPlatform = false;
      game.playSound('jump.mp3');
      game.vibrate(duration: 50);
    }

    position.y += _velocity.y * dt;
    position.x += _moveDirection * _horizontalSpeed * dt;

    if (position.x < size.x / 2) {
      position.x = size.x / 2;
      _moveDirection = 0;
    }
    if (position.x > game.size.x - size.x / 2) {
      position.x = game.size.x - size.x / 2;
      _moveDirection = 0;
    }

    final cameraBottom = game.camera.viewfinder.position.y + game.size.y / 2;
    if (position.y > cameraBottom + size.y) {
      _hasFallen = true;
      game.gameOver();
    }
  }

  void move(double deltaX) {
    if (_hasFallen) return;
    _moveDirection = deltaX.sign;
  }

  void stopMoving() {
    _moveDirection = 0.0;
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (_hasFallen) return;
    super.onCollision(intersectionPoints, other);

    if (other is Platform) {
      if (_velocity.y > 0 && position.y + size.y / 2 < other.y) {
        _velocity.y = 0;
        position.y = other.y - (other.size.y / 2) - (size.y / 2);
        _isOnPlatform = true;
      }
    } else if (other is Egg) {
      if (other.isMounted) {
        other.removeFromParent();
        game.increaseScore(other.value);
      }
    } else if (other is FinishPlatform) {
      if (_velocity.y > 0) {
        _velocity.setZero();
        _isOnPlatform = true;
        position = other.position;
        game.gameWin();
      }
    }
  }

  void reset() {
    _velocity.setZero();
    _isOnPlatform = false;
    _moveDirection = 0.0;
    _hasFallen = false;
  }
}
