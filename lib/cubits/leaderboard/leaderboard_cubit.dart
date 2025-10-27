import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/leaderboard/leaderboard_state.dart';
import 'package:test_task/models/score_entry.dart';
import 'package:test_task/services/storage_service.dart';

class LeaderboardCubit extends Cubit<LeaderboardState> {
  final StorageService _storageService;

  LeaderboardCubit(this._storageService) : super(const LeaderboardState());

  final List<ScoreEntry> _mockScores = [
    ScoreEntry(username: 'ChickenGod', score: 9999),
    ScoreEntry(username: 'Bot_Alice', score: 7500),
    ScoreEntry(username: 'Bot_Bob', score: 3000),
    ScoreEntry(username: 'NoobMaster69', score: 1200),
  ];

  Future<void> loadLeaderboard() async {
    emit(state.copyWith(isLoading: true));
    final userScores = await _storageService.getLeaderboardScores();
    final allScores = [..._mockScores, ...userScores];
    allScores.sort((a, b) => b.score.compareTo(a.score));

    emit(state.copyWith(scores: allScores, isLoading: false));
  }

  Future<void> addNewScore({
    required String username,
    required int score,
    required String? avatarPath,
  }) async {
    final newEntry = ScoreEntry(
      username: username,
      score: score,
      avatarPath: avatarPath,
    );
    await _storageService.saveNewScore(newEntry);

    loadLeaderboard();
  }
}
