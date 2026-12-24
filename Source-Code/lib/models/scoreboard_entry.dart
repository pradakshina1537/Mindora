import 'learner_profile.dart';
import 'quiz_attempt.dart';

/// Persisted scoreboard / leaderboard record for a completed quiz run.
class ScoreboardEntry {
  const ScoreboardEntry({
    required this.id,
    required this.learnerId,
    required this.displayName,
    this.avatar = LearnerAvatar.architect,
    this.isGuest = false,
    this.mode = QuizMode.practice,
    this.categoryId = 'all',
    required this.score,
    required this.totalQuestions,
    this.xpEarned = 0,
    this.durationSeconds = 0,
    required this.achievedAt,
  });

  final String id;
  final String learnerId;
  final String displayName;
  final LearnerAvatar avatar;
  final bool isGuest;
  final QuizMode mode;
  final String categoryId;
  final int score;
  final int totalQuestions;
  final int xpEarned;
  final int durationSeconds;
  final DateTime achievedAt;

  double get accuracy =>
      totalQuestions == 0 ? 0.0 : score / totalQuestions;

  int get accuracyPercent => (accuracy * 100).round();

  ScoreboardEntry copyWith({
    String? id,
    String? learnerId,
    String? displayName,
    LearnerAvatar? avatar,
    bool? isGuest,
    QuizMode? mode,
    String? categoryId,
    int? score,
    int? totalQuestions,
    int? xpEarned,
    int? durationSeconds,
    DateTime? achievedAt,
  }) {
    return ScoreboardEntry(
      id: id ?? this.id,
      learnerId: learnerId ?? this.learnerId,
      displayName: displayName ?? this.displayName,
      avatar: avatar ?? this.avatar,
      isGuest: isGuest ?? this.isGuest,
      mode: mode ?? this.mode,
      categoryId: categoryId ?? this.categoryId,
      score: score ?? this.score,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      xpEarned: xpEarned ?? this.xpEarned,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      achievedAt: achievedAt ?? this.achievedAt,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'learnerId': learnerId,
        'displayName': displayName,
        'avatar': avatar.id,
        'isGuest': isGuest,
        'mode': mode.name,
        'categoryId': categoryId,
        'score': score,
        'totalQuestions': totalQuestions,
        'xpEarned': xpEarned,
        'durationSeconds': durationSeconds,
        'achievedAt': achievedAt.toIso8601String(),
      };

  factory ScoreboardEntry.fromJson(Map<String, dynamic> json) {
    return ScoreboardEntry(
      id: (json['id'] ?? '').toString(),
      learnerId: (json['learnerId'] ?? '').toString(),
      displayName: (json['displayName'] ?? 'Explorer').toString(),
      avatar: LearnerAvatar.fromId(json['avatar']?.toString()),
      isGuest: json['isGuest'] as bool? ?? false,
      mode: QuizMode.fromName((json['mode'] ?? '').toString()),
      categoryId: (json['categoryId'] ?? 'all').toString(),
      score: (json['score'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      xpEarned: (json['xpEarned'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      achievedAt: DateTime.tryParse((json['achievedAt'] ?? '').toString()) ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScoreboardEntry &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
