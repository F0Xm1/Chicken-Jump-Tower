import 'package:flutter/foundation.dart';

@immutable
class SettingsState {
  final bool isSoundOn;
  final bool isVibrationOn;
  final bool isNotificationOn;
  final bool isLoading;

  const SettingsState({
    required this.isSoundOn,
    required this.isVibrationOn,
    required this.isNotificationOn,
    this.isLoading = false,
  });

  SettingsState copyWith({
    bool? isSoundOn,
    bool? isVibrationOn,
    bool? isNotificationOn,
    bool? isLoading,
  }) {
    return SettingsState(
      isSoundOn: isSoundOn ?? this.isSoundOn,
      isVibrationOn: isVibrationOn ?? this.isVibrationOn,
      isNotificationOn: isNotificationOn ?? this.isNotificationOn,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
