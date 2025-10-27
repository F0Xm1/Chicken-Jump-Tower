import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_task/models/score_entry.dart';

class StorageService {
  StorageService._privateConstructor();

  static final StorageService instance = StorageService._privateConstructor();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> saveUsername(String username) async {
    await init();
    _prefs?.setString('username', username);
  }

  String getUsername() {
    return _prefs?.getString('username') ?? 'Player123';
  }

  Future<void> saveEmail(String email) async {
    await init();
    _prefs?.setString('email', email);
  }

  String getEmail() {
    return _prefs?.getString('email') ?? 'player@email.com';
  }

  Future<void> saveSettings(
    bool sound,
    bool vibration,
    bool notification,
  ) async {
    await init();
    _prefs?.setBool('settings_sound', sound);
    _prefs?.setBool('settings_vibration', vibration);
    _prefs?.setBool('settings_notification', notification);
  }

  bool getSoundSetting() {
    return _prefs?.getBool('settings_sound') ?? true;
  }

  bool getVibrationSetting() {
    return _prefs?.getBool('settings_vibration') ?? true;
  }

  bool getNotificationSetting() {
    return _prefs?.getBool('settings_notification') ?? false;
  }

  Future<void> saveHighestLevel(int level) async {
    await init();
    _prefs?.setInt('highest_level', level);
  }

  int getHighestLevel() {
    return _prefs?.getInt('highest_level') ?? 1;
  }

  Future<List<ScoreEntry>> getLeaderboardScores() async {
    await init();
    final List<String> scoresJson =
        _prefs?.getStringList('leaderboard_scores') ?? [];

    return scoresJson
        .map(
          (jsonString) => ScoreEntry.fromJson(
            jsonDecode(jsonString) as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> saveNewScore(ScoreEntry newScore) async {
    await init();
    final scores = await getLeaderboardScores();
    scores.add(newScore);

    final List<String> scoresJson = scores
        .map((entry) => jsonEncode(entry.toJson()))
        .toList();

    _prefs?.setStringList('leaderboard_scores', scoresJson);
  }
  Future<void> saveCoinBalance(int balance) async {
    await init();
    _prefs?.setInt('coin_balance', balance);
  }


  int getCoinBalance() {
    return _prefs?.getInt('coin_balance') ?? 1000;
  }


  Future<void> saveSelectedAvatar(String avatarPath) async {
    await init();
    _prefs?.setString('selected_avatar', avatarPath);
  }


  String getSelectedAvatar() {
    return _prefs?.getString('selected_avatar') ?? 'assets/images/chicken.png';
  }


  Future<void> savePurchasedAvatars(List<String> avatarPaths) async {
    await init();
    _prefs?.setStringList('purchased_avatars', avatarPaths);
  }

  List<String> getPurchasedAvatars() {
    return _prefs?.getStringList('purchased_avatars') ??
        ['assets/images/chicken.png'];
  }
}
