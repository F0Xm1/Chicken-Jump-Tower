import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';
import 'package:test_task/cubits/settings/settings_cubit.dart';
import 'package:test_task/game/egg.dart';
import 'package:test_task/game/finish_platform.dart';
import 'package:test_task/game/level_manager.dart';
import 'package:test_task/game/platform.dart';
import 'package:test_task/game/player.dart';
import 'package:vibration/vibration.dart';

class ChickenGameLogic extends FlameGame
    with HasCollisionDetection, DragCallbacks {
  final int levelNum;
  final void Function(int) onScoreIncrease;
  final String selectedAvatarPath;
  final SettingsCubit settingsCubit;

  final ValueNotifier<int> scoreNotifier = ValueNotifier(0);

  int get currentScore => scoreNotifier.value;

  ChickenGameLogic({
    required this.levelNum,
    required this.onScoreIncrease,
    required this.selectedAvatarPath,
    required this.settingsCubit,
  });

  late Player player;
  List<Platform> platforms = [];
  double _horizontalDragDelta = 0;
  final double cameraLerpFactor = 0.1;

  late LevelManager levelManager;

  @override
  Future<void> onLoad() async {
    await FlameAudio.audioCache.loadAll([
      'jump.mp3',
      'collect.mp3',
      'win.mp3',
      'lose.mp3',
    ]);

    player = Player(avatarPath: selectedAvatarPath);
    world = World();
    camera = CameraComponent(world: world);
    levelManager = LevelManager(levelNum: levelNum);

    await addAll([world, camera, levelManager]);
    levelManager.generateInitialLevel();
    _positionPlayerAndCamera();
    await world.add(player);
  }

  void _positionPlayerAndCamera() {
    if (platforms.isNotEmpty) {
      player.position = Vector2(
        platforms[0].position.x,
        platforms[0].position.y -
            (levelManager.platformHeight / 2) -
            (player.size.y / 2),
      );
    } else {
      player.position = Vector2(size.x / 2, size.y / 2);
    }
    camera.viewfinder.position = player.position;
    camera.viewfinder.position.x = size.x / 2;
  }

  @override
  void update(double dt) {
    super.update(dt);
    final currentCameraY = camera.viewfinder.position.y;
    final targetCameraY = player.position.y;
    final newCameraY = lerpDouble(
      currentCameraY,
      targetCameraY,
      cameraLerpFactor,
    );
    if (newCameraY != null) {
      camera.viewfinder.position = Vector2(size.x / 2, newCameraY);
    }
  }

  void increaseScore(int value) {
    scoreNotifier.value += value;
    onScoreIncrease(value);
    playSound('collect.mp3');
    vibrate();
  }

  void gameOver() {
    pauseEngine();
    overlays.add('LoseMenu');
    playSound('lose.mp3');
    vibrate(duration: 500);
  }

  void gameWin() {
    pauseEngine();
    overlays.add('WinMenu');
    playSound('win.mp3');
    vibrate();
  }

  void playSound(String fileName) {
    if (settingsCubit.state.isSoundOn) {
      FlameAudio.play(fileName);
    }
  }

  void vibrate({int duration = 100}) async {
    if (settingsCubit.state.isVibrationOn) {
      final bool hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator) {
        Vibration.vibrate(duration: duration);
      }
    }
  }

  void restartGame() {
    player.reset();
    scoreNotifier.value = 0;

    resumeEngine();

    world.removeAll(world.children.whereType<Platform>());
    world.removeAll(world.children.whereType<Egg>());
    world.removeAll(world.children.whereType<FinishPlatform>());

    levelManager.generateInitialLevel();

    _positionPlayerAndCamera();
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    super.onDragUpdate(event);
    _horizontalDragDelta = event.localDelta.x;
    player.move(_horizontalDragDelta);
  }

  @override
  void onDragEnd(DragEndEvent event) {
    super.onDragEnd(event);
    _horizontalDragDelta = 0.0;
    player.stopMoving();
  }
}
