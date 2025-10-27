import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/settings/settings_state.dart';
import 'package:test_task/services/storage_service.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final StorageService _storageService;

  SettingsCubit(this._storageService)
    : super(
        const SettingsState(
          isSoundOn: true,
          isVibrationOn: true,
          isNotificationOn: false,
        ),
      );

  void loadSettings() {
    emit(state.copyWith(isLoading: true));
    final sound = _storageService.getSoundSetting();
    final vibration = _storageService.getVibrationSetting();
    final notification = _storageService.getNotificationSetting();

    emit(
      state.copyWith(
        isSoundOn: sound,
        isVibrationOn: vibration,
        isNotificationOn: notification,
        isLoading: false,
      ),
    );
  }

  Future<void> saveSettings({
    required bool sound,
    required bool vibration,
    required bool notification,
  }) async {
    emit(state.copyWith(isLoading: true));

    await _storageService.saveSettings(sound, vibration, notification);

    emit(
      state.copyWith(
        isSoundOn: sound,
        isVibrationOn: vibration,
        isNotificationOn: notification,
        isLoading: false,
      ),
    );
  }
}
