import 'package:flutter/foundation.dart';

@immutable
class LevelsState {
  final int highestLevelUnlocked;

  const LevelsState({this.highestLevelUnlocked = 1});

  LevelsState copyWith({int? highestLevelUnlocked}) {
    return LevelsState(
      highestLevelUnlocked: highestLevelUnlocked ?? this.highestLevelUnlocked,
    );
  }
}
