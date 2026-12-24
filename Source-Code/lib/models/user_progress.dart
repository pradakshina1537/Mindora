import 'package:material_ui/material_ui.dart';

/// Persisted player progress and statistics stored via shared_preferences.
class UserProgress {
  const UserProgress({
    this.playerName = '',
    this.totalXp = 0,
    this.quizzesCompleted = 0,
    this.totalCorrect = 0,
    this.totalAnswered = 0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.lastDailyDate = '',
    this.categoryBestScores = const <String, int>{},
    this.unlockedBadgeIds = const <String>[],
    this.masteredQuestionIds = const <String>[],
  });

  final String playerName;
  final int totalXp;
  final int quizzesCompleted;
  final int totalCorrect;
  final int totalAnswered;
  final int currentStreak;
  final int bestStreak;
  final String lastDailyDate;
  final Map<String, int> categoryBestScores;
  final List<String> unlockedBadgeIds;
  final List<String> masteredQuestionIds;

  bool get hasProfile => playerName.trim().isNotEmpty;

  double get accuracy =>
      totalAnswered == 0 ? 0.0 : totalCorrect / totalAnswered;

  UserProgress copyWith({
    String? playerName,
    int? totalXp,
    int? quizzesCompleted,
    int? totalCorrect,
    int? totalAnswered,
    int? currentStreak,
    int? bestStreak,
    String? lastDailyDate,
    Map<String, int>? categoryBestScores,
    List<String>? unlockedBadgeIds,
    List<String>? masteredQuestionIds,
  }) {
    return UserProgress(
      playerName: playerName ?? this.playerName,
      totalXp: totalXp ?? this.totalXp,
      quizzesCompleted: quizzesCompleted ?? this.quizzesCompleted,
      totalCorrect: totalCorrect ?? this.totalCorrect,
      totalAnswered: totalAnswered ?? this.totalAnswered,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      lastDailyDate: lastDailyDate ?? this.lastDailyDate,
      categoryBestScores: categoryBestScores ?? this.categoryBestScores,
      unlockedBadgeIds: unlockedBadgeIds ?? this.unlockedBadgeIds,
      masteredQuestionIds: masteredQuestionIds ?? this.masteredQuestionIds,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'playerName': playerName,
        'totalXp': totalXp,
        'quizzesCompleted': quizzesCompleted,
        'totalCorrect': totalCorrect,
        'totalAnswered': totalAnswered,
        'currentStreak': currentStreak,
        'bestStreak': bestStreak,
        'lastDailyDate': lastDailyDate,
        'categoryBestScores': categoryBestScores,
        'unlockedBadgeIds': unlockedBadgeIds,
        'masteredQuestionIds': masteredQuestionIds,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    final rawScores = json['categoryBestScores'];
    final scores = <String, int>{};
    if (rawScores is Map) {
      for (final entry in rawScores.entries) {
        final value = entry.value;
        if (value is num) {
          scores[entry.key.toString()] = value.toInt();
        }
      }
    }

    List<String> toStringList(dynamic raw) {
      if (raw is List) {
        return raw.map((e) => e.toString()).toList();
      }
      return const <String>[];
    }

    return UserProgress(
      playerName: (json['playerName'] ?? '').toString(),
      totalXp: (json['totalXp'] as num?)?.toInt() ?? 0,
      quizzesCompleted: (json['quizzesCompleted'] as num?)?.toInt() ?? 0,
      totalCorrect: (json['totalCorrect'] as num?)?.toInt() ?? 0,
      totalAnswered: (json['totalAnswered'] as num?)?.toInt() ?? 0,
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
      lastDailyDate: (json['lastDailyDate'] ?? '').toString(),
      categoryBestScores: scores,
      unlockedBadgeIds: toStringList(json['unlockedBadgeIds']),
      masteredQuestionIds: toStringList(json['masteredQuestionIds']),
    );
  }
}

/// Persisted user preferences for theme and quiz pacing.
class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.questionsPerQuiz = 10,
    this.timerEnabled = true,
    this.secondsPerQuestion = 20,
  });

  final ThemeMode themeMode;
  final int questionsPerQuiz;
  final bool timerEnabled;
  final int secondsPerQuestion;

  AppSettings copyWith({
    ThemeMode? themeMode,
    int? questionsPerQuiz,
    bool? timerEnabled,
    int? secondsPerQuestion,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      questionsPerQuiz: questionsPerQuiz ?? this.questionsPerQuiz,
      timerEnabled: timerEnabled ?? this.timerEnabled,
      secondsPerQuestion: secondsPerQuestion ?? this.secondsPerQuestion,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'themeMode': themeMode.name,
        'questionsPerQuiz': questionsPerQuiz,
        'timerEnabled': timerEnabled,
        'secondsPerQuestion': secondsPerQuestion,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final modeName = (json['themeMode'] ?? 'system').toString();
    final mode = ThemeMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ThemeMode.system,
    );
    return AppSettings(
      themeMode: mode,
      questionsPerQuiz: (json['questionsPerQuiz'] as num?)?.toInt() ?? 10,
      timerEnabled: json['timerEnabled'] as bool? ?? true,
      secondsPerQuestion: (json['secondsPerQuestion'] as num?)?.toInt() ?? 20,
    );
  }
}
