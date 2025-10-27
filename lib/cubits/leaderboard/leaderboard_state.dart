import 'package:flutter/foundation.dart';
import 'package:test_task/models/score_entry.dart';

@immutable
class LeaderboardState {
  final List<ScoreEntry> scores;
  final bool isLoading;

  const LeaderboardState({this.scores = const [], this.isLoading = false});

  LeaderboardState copyWith({List<ScoreEntry>? scores, bool? isLoading}) {
    return LeaderboardState(
      scores: scores ?? this.scores,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
