import 'dart:convert';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/learner_profile.dart';
import '../models/quiz_attempt.dart';
import '../models/scoreboard_entry.dart';
import '../models/user_progress.dart';
import 'quiz_engine.dart';

/// SharedPreferences-backed storage for profiles, active user ID, bookmarks,
/// studied topics, quiz attempts, mistakes, XP, streaks, theme, and timer duration.
class ProgressStorageService {
  ProgressStorageService(this._prefs);

  static const String profilesKey = 'mindora_v1_profiles';
  static const String activeUserIdKey = 'mindora_v1_active_user_id';
  static const String themeModeKey = 'mindora_v1_theme_mode';
  static const String timerDurationSecondsKey = 'mindora_v1_timer_seconds';
  static const String settingsKey = 'mindora_v1_settings';
  static const String scoreboardKey = 'mindora_v1_scoreboard';

  static const String _bookmarksPrefix = 'mindora_v1_bookmarks_';
  static const String _studiedTopicsPrefix = 'mindora_v1_studied_topics_';
  static const String _attemptsPrefix = 'mindora_v1_attempts_';
  static const String _mistakesPrefix = 'mindora_v1_mistakes_';
  static const String _xpPrefix = 'mindora_v1_xp_';
  static const String _currentStreakPrefix = 'mindora_v1_streak_current_';
  static const String _bestStreakPrefix = 'mindora_v1_streak_best_';
  static const String _badgesPrefix = 'mindora_v1_badges_';

  static const int defaultTimerDurationSeconds = 20;

  final SharedPreferences _prefs;

  static Future<ProgressStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return ProgressStorageService(prefs);
  }

  String _scope(String? userId) {
    final candidate = userId?.trim();
    if (candidate != null && candidate.isNotEmpty) {
      return candidate;
    }
    final active = loadActiveUserId();
    if (active != null && active.isNotEmpty) {
      return active;
    }
    return 'default';
  }

  // ---------------------------------------------------------------------------
  // Profiles & Active User ID
  // ---------------------------------------------------------------------------

  List<LearnerProfile> loadProfiles() {
    final raw = _prefs.getString(profilesKey);
    if (raw == null || raw.isEmpty) {
      return const <LearnerProfile>[];
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(LearnerProfile.fromJson)
            .toList(growable: false);
      }
    } catch (_) {
      // Ignore malformed payloads and fall back safely.
    }
    return const <LearnerProfile>[];
  }

  Future<bool> saveProfiles(List<LearnerProfile> profiles) {
    final payload = profiles.map((p) => p.toJson()).toList(growable: false);
    return _prefs.setString(profilesKey, jsonEncode(payload));
  }

  Future<void> upsertProfile(LearnerProfile profile) async {
    final existing = loadProfiles().toList(growable: true);
    final idx = existing.indexWhere((p) => p.id == profile.id);
    if (idx >= 0) {
      existing[idx] = profile;
    } else {
      existing.add(profile);
    }
    await saveProfiles(existing);
  }

  Future<void> deleteProfile(String userId) async {
    final filtered =
        loadProfiles().where((p) => p.id != userId).toList(growable: false);
    await saveProfiles(filtered);
    if (loadActiveUserId() == userId) {
      await saveActiveUserId(null);
    }
    await clearUserProgress(userId);
  }

  String? loadActiveUserId() {
    final raw = _prefs.getString(activeUserIdKey);
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    return raw;
  }

  Future<bool> saveActiveUserId(String? userId) {
    final cleaned = userId?.trim();
    if (cleaned == null || cleaned.isEmpty) {
      return _prefs.remove(activeUserIdKey);
    }
    return _prefs.setString(activeUserIdKey, cleaned);
  }

  LearnerProfile? loadActiveProfile() {
    final activeId = loadActiveUserId();
    if (activeId == null) return null;
    for (final profile in loadProfiles()) {
      if (profile.id == activeId) {
        return profile;
      }
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Bookmarks
  // ---------------------------------------------------------------------------

  Set<String> loadBookmarks({String? userId}) {
    final list = _prefs.getStringList('$_bookmarksPrefix${_scope(userId)}');
    return list == null ? <String>{} : Set<String>.from(list);
  }

  Future<bool> saveBookmarks(Set<String> bookmarkIds, {String? userId}) {
    return _prefs.setStringList(
      '$_bookmarksPrefix${_scope(userId)}',
      bookmarkIds.toList(growable: false),
    );
  }

  Future<bool> toggleBookmark(String itemId, {String? userId}) async {
    final bookmarks = loadBookmarks(userId: userId);
    final added = bookmarks.add(itemId);
    if (!added) {
      bookmarks.remove(itemId);
    }
    await saveBookmarks(bookmarks, userId: userId);
    return added;
  }

  // ---------------------------------------------------------------------------
  // Studied Topics
  // ---------------------------------------------------------------------------

  Set<String> loadStudiedTopics({String? userId}) {
    final list =
        _prefs.getStringList('$_studiedTopicsPrefix${_scope(userId)}');
    return list == null ? <String>{} : Set<String>.from(list);
  }

  Future<bool> saveStudiedTopics(Set<String> topicIds, {String? userId}) {
    return _prefs.setStringList(
      '$_studiedTopicsPrefix${_scope(userId)}',
      topicIds.toList(growable: false),
    );
  }

  Future<void> markTopicStudied(String topicId, {String? userId}) async {
    final studied = loadStudiedTopics(userId: userId);
    if (studied.add(topicId)) {
      await saveStudiedTopics(studied, userId: userId);
    }
  }

  // ---------------------------------------------------------------------------
  // Quiz Attempts
  // ---------------------------------------------------------------------------

  List<QuizAttempt> loadQuizAttempts({String? userId}) {
    final raw = _prefs.getString('$_attemptsPrefix${_scope(userId)}');
    if (raw == null || raw.isEmpty) {
      return const <QuizAttempt>[];
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(QuizAttempt.fromJson)
            .toList(growable: false);
      }
    } catch (_) {
      // Ignore malformed payloads.
    }
    return const <QuizAttempt>[];
  }

  Future<bool> saveQuizAttempts(
    List<QuizAttempt> attempts, {
    String? userId,
  }) {
    final payload = attempts.map((a) => a.toJson()).toList(growable: false);
    return _prefs.setString(
      '$_attemptsPrefix${_scope(userId)}',
      jsonEncode(payload),
    );
  }

  Future<void> addQuizAttempt(
    QuizAttempt attempt, {
    String? userId,
  }) async {
    final updated = <QuizAttempt>[attempt, ...loadQuizAttempts(userId: userId)];
    await saveQuizAttempts(updated, userId: userId);
  }

  // ---------------------------------------------------------------------------
  // Mistakes (Mistake Bank IDs)
  // ---------------------------------------------------------------------------

  Set<String> loadMistakes({String? userId}) {
    final list = _prefs.getStringList('$_mistakesPrefix${_scope(userId)}');
    return list == null ? <String>{} : Set<String>.from(list);
  }

  Future<bool> saveMistakes(Set<String> mistakeIds, {String? userId}) {
    return _prefs.setStringList(
      '$_mistakesPrefix${_scope(userId)}',
      mistakeIds.toList(growable: false),
    );
  }

  Future<Set<String>> updateMistakes({
    Set<String> add = const <String>{},
    Set<String> remove = const <String>{},
    String? userId,
  }) async {
    final mistakes = loadMistakes(userId: userId)
      ..addAll(add)
      ..removeAll(remove);
    await saveMistakes(mistakes, userId: userId);
    return mistakes;
  }

  // ---------------------------------------------------------------------------
  // XP & Streaks
  // ---------------------------------------------------------------------------

  int loadXp({String? userId}) {
    return _prefs.getInt('$_xpPrefix${_scope(userId)}') ?? 0;
  }

  Future<bool> saveXp(int xp, {String? userId}) {
    return _prefs.setInt('$_xpPrefix${_scope(userId)}', max(0, xp));
  }

  Future<int> addXp(int delta, {String? userId}) async {
    final next = max(0, loadXp(userId: userId) + delta);
    await saveXp(next, userId: userId);
    return next;
  }

  int loadCurrentStreak({String? userId}) {
    return _prefs.getInt('$_currentStreakPrefix${_scope(userId)}') ?? 0;
  }

  int loadBestStreak({String? userId}) {
    return _prefs.getInt('$_bestStreakPrefix${_scope(userId)}') ?? 0;
  }

  Future<void> saveStreaks({
    required int currentStreak,
    int? bestStreak,
    String? userId,
  }) async {
    final scope = _scope(userId);
    final safeCurrent = max(0, currentStreak);
    final existingBest = loadBestStreak(userId: userId);
    final safeBest = max(existingBest, max(safeCurrent, bestStreak ?? 0));
    await _prefs.setInt('$_currentStreakPrefix$scope', safeCurrent);
    await _prefs.setInt('$_bestStreakPrefix$scope', safeBest);
  }

  // ---------------------------------------------------------------------------
  // Unlocked Badges & Scoreboard
  // ---------------------------------------------------------------------------

  Set<String> loadUnlockedBadges({String? userId}) {
    final list = _prefs.getStringList('$_badgesPrefix${_scope(userId)}');
    return list == null ? <String>{} : Set<String>.from(list);
  }

  Future<bool> saveUnlockedBadges(Set<String> badgeIds, {String? userId}) {
    return _prefs.setStringList(
      '$_badgesPrefix${_scope(userId)}',
      badgeIds.toList(growable: false),
    );
  }

  List<ScoreboardEntry> loadScoreboard() {
    final raw = _prefs.getString(scoreboardKey);
    if (raw == null || raw.isEmpty) {
      return const <ScoreboardEntry>[];
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(ScoreboardEntry.fromJson)
            .toList(growable: false);
      }
    } catch (_) {
      // Ignore malformed payloads.
    }
    return const <ScoreboardEntry>[];
  }

  Future<void> addScoreboardEntry(ScoreboardEntry entry) async {
    final entries = <ScoreboardEntry>[entry, ...loadScoreboard()];
    entries.sort((a, b) => b.xpEarned.compareTo(a.xpEarned));
    final payload =
        entries.take(50).map((e) => e.toJson()).toList(growable: false);
    await _prefs.setString(scoreboardKey, jsonEncode(payload));
  }

  // ---------------------------------------------------------------------------
  // Theme & Timer Duration
  // ---------------------------------------------------------------------------

  ThemeMode loadThemeMode() {
    final raw = _prefs.getString(themeModeKey);
    if (raw == null || raw.isEmpty) {
      return loadSettings().themeMode;
    }
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == raw,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setString(themeModeKey, mode.name);
    final settings = loadSettings().copyWith(themeMode: mode);
    await _prefs.setString(settingsKey, jsonEncode(settings.toJson()));
  }

  int loadTimerDurationSeconds() {
    return _prefs.getInt(timerDurationSecondsKey) ??
        loadSettings().secondsPerQuestion;
  }

  Duration loadTimerDuration() {
    return Duration(seconds: loadTimerDurationSeconds());
  }

  Future<void> saveTimerDurationSeconds(int seconds) async {
    final clamped = max(5, seconds);
    await _prefs.setInt(timerDurationSecondsKey, clamped);
    final settings = loadSettings().copyWith(secondsPerQuestion: clamped);
    await _prefs.setString(settingsKey, jsonEncode(settings.toJson()));
  }

  Future<void> saveTimerDuration(Duration duration) {
    return saveTimerDurationSeconds(duration.inSeconds);
  }

  AppSettings loadSettings() {
    final raw = _prefs.getString(settingsKey);
    if (raw == null || raw.isEmpty) {
      return AppSettings(
        secondsPerQuestion:
            _prefs.getInt(timerDurationSecondsKey) ?? defaultTimerDurationSeconds,
      );
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return AppSettings.fromJson(decoded);
      }
    } catch (_) {
      // Ignore malformed payloads.
    }
    return const AppSettings();
  }

  Future<void> saveSettings(AppSettings settings) async {
    await _prefs.setString(themeModeKey, settings.themeMode.name);
    await _prefs.setInt(
      timerDurationSecondsKey,
      max(5, settings.secondsPerQuestion),
    );
    await _prefs.setString(settingsKey, jsonEncode(settings.toJson()));
  }

  // ---------------------------------------------------------------------------
  // Composite Quiz Persistence & Reset
  // ---------------------------------------------------------------------------

  /// Persists a completed [QuizEvaluation] across attempts, mistakes, XP,
  /// streaks, profile summary, and scoreboard.
  Future<void> recordQuizEvaluation(
    QuizEvaluation evaluation, {
    LearnerProfile? learner,
    String? userId,
  }) async {
    final scope = learner?.id ?? _scope(userId);
    await addQuizAttempt(evaluation.attempt, userId: scope);
    await saveMistakes(evaluation.updatedMistakeBankIds, userId: scope);
    final nextXp = await addXp(evaluation.totalXpEarned, userId: scope);
    await saveStreaks(
      currentStreak: evaluation.updatedDailyStreak,
      userId: scope,
    );

    if (learner != null) {
      final updatedProfile = learner.copyWith(
        totalXp: nextXp,
        streakCount: evaluation.updatedDailyStreak,
        lastActiveAt: evaluation.attempt.completedAt ?? DateTime.now(),
      );
      await upsertProfile(updatedProfile);
      await addScoreboardEntry(
        evaluation.toScoreboardEntry(learner: updatedProfile),
      );
    }
  }

  Future<void> clearUserProgress(String userId) async {
    final scope = userId.trim();
    if (scope.isEmpty) return;
    await _prefs.remove('$_bookmarksPrefix$scope');
    await _prefs.remove('$_studiedTopicsPrefix$scope');
    await _prefs.remove('$_attemptsPrefix$scope');
    await _prefs.remove('$_mistakesPrefix$scope');
    await _prefs.remove('$_xpPrefix$scope');
    await _prefs.remove('$_currentStreakPrefix$scope');
    await _prefs.remove('$_bestStreakPrefix$scope');
    await _prefs.remove('$_badgesPrefix$scope');
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
