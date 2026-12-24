import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_progress.dart';

/// Local offline-first persistence backed by shared_preferences.
class StorageService {
  StorageService(this._prefs);

  static const String progressKey = 'mindora_progress_v1';
  static const String settingsKey = 'mindora_settings_v1';

  final SharedPreferences _prefs;

  static Future<StorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  UserProgress loadProgress() {
    final raw = _prefs.getString(progressKey);
    if (raw == null || raw.isEmpty) {
      return const UserProgress();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return UserProgress.fromJson(decoded);
      }
    } catch (_) {
      // Fall back cleanly if stored payload is malformed.
    }
    return const UserProgress();
  }

  Future<bool> saveProgress(UserProgress progress) {
    return _prefs.setString(progressKey, jsonEncode(progress.toJson()));
  }

  AppSettings loadSettings() {
    final raw = _prefs.getString(settingsKey);
    if (raw == null || raw.isEmpty) {
      return const AppSettings();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return AppSettings.fromJson(decoded);
      }
    } catch (_) {
      // Fall back cleanly if stored payload is malformed.
    }
    return const AppSettings();
  }

  Future<bool> saveSettings(AppSettings settings) {
    return _prefs.setString(settingsKey, jsonEncode(settings.toJson()));
  }

  Future<void> clearProgress() async {
    await _prefs.remove(progressKey);
  }
}
