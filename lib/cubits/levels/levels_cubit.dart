import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/levels/levels_state.dart';
import 'package:test_task/services/storage_service.dart';

class LevelsCubit extends Cubit<LevelsState> {
  final StorageService _storageService;

  LevelsCubit(this._storageService) : super(const LevelsState());

  void loadLevels() {
    final highestLevel = _storageService.getHighestLevel();
    emit(state.copyWith(highestLevelUnlocked: highestLevel));
  }

  Future<void> completeLevel(int level) async {
    if (level == state.highestLevelUnlocked) {
      final newHighestLevel = level + 1;
      await _storageService.saveHighestLevel(newHighestLevel);
      emit(state.copyWith(highestLevelUnlocked: newHighestLevel));
    }
  }
}
