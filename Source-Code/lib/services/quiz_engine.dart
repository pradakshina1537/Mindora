import 'dart:math';

import '../data/quiz_question_data.dart';
import '../models/learner_profile.dart';
import '../models/quiz_attempt.dart';
import '../models/quiz_question.dart';
import '../models/scoreboard_entry.dart';

/// Detailed evaluation summary returned by [QuizEngine.evaluateAttempt].
class QuizEvaluation {
  const QuizEvaluation({
    required this.attempt,
    required this.totalQuestions,
    required this.correctCount,
    required this.wrongCount,
    required this.skippedCount,
    required this.accuracy,
    required this.accuracyPercent,
    required this.maxAnswerStreak,
    required this.endingAnswerStreak,
    required this.updatedDailyStreak,
    required this.baseXp,
    required this.streakBonusXp,
    required this.speedBonusXp,
    required this.modeBonusXp,
    required this.totalXpEarned,
    required this.duration,
    required this.averageSecondsPerQuestion,
    required this.updatedMistakeBankIds,
  });

  final QuizAttempt attempt;
  final int totalQuestions;
  final int correctCount;
  final int wrongCount;
  final int skippedCount;
  final double accuracy;
  final int accuracyPercent;
  final int maxAnswerStreak;
  final int endingAnswerStreak;
  final int updatedDailyStreak;
  final int baseXp;
  final int streakBonusXp;
  final int speedBonusXp;
  final int modeBonusXp;
  final int totalXpEarned;
  final Duration duration;
  final double averageSecondsPerQuestion;
  final Set<String> updatedMistakeBankIds;

  int get durationSeconds => duration.inSeconds;

  String get formattedScore => QuizEngine.formatScore(correctCount, totalQuestions);
  String get formattedDuration => QuizEngine.formatDuration(duration);
  String get formattedXp => QuizEngine.formatEarnedXp(totalXpEarned);

  ScoreboardEntry toScoreboardEntry({
    required LearnerProfile learner,
    String? entryId,
  }) {
    return ScoreboardEntry(
      id: entryId ?? 'score_${attempt.id}',
      learnerId: learner.id,
      displayName: learner.displayName,
      avatar: learner.avatar,
      isGuest: learner.isGuest,
      mode: attempt.mode,
      categoryId: attempt.categoryId,
      score: correctCount,
      totalQuestions: totalQuestions,
      xpEarned: totalXpEarned,
      durationSeconds: durationSeconds,
      achievedAt: attempt.completedAt ?? attempt.startedAt,
    );
  }
}

/// Core quiz filtering, scoring, streak, duration, formatting, and XP service.
class QuizEngine {
  QuizEngine({
    List<QuizQuestion>? questions,
  }) : questions = questions ?? quizQuestionsData;

  final List<QuizQuestion> questions;

  /// Filters the question pool by category, difficulty, type, and optional mistake bank IDs.
  List<QuizQuestion> filterQuestions({
    String? categoryId,
    QuizDifficulty? difficulty,
    QuizQuestionType? questionType,
    QuizMode mode = QuizMode.practice,
    Set<String>? mistakeBankIds,
    bool restrictToMistakeBank = false,
  }) {
    final useMistakesOnly =
        mode == QuizMode.mistakesReview || restrictToMistakeBank;

    if (useMistakesOnly &&
        (mistakeBankIds == null || mistakeBankIds.isEmpty)) {
      return const <QuizQuestion>[];
    }

    final normalizedCategory = categoryId?.trim();
    final filterByCategory = normalizedCategory != null &&
        normalizedCategory.isNotEmpty &&
        normalizedCategory != 'all';

    return questions.where((q) {
      if (useMistakesOnly && !mistakeBankIds!.contains(q.id)) {
        return false;
      }
      if (filterByCategory && q.category.id != normalizedCategory) {
        return false;
      }
      if (difficulty != null && q.difficulty != difficulty) {
        return false;
      }
      if (questionType != null && q.type != questionType) {
        return false;
      }
      return true;
    }).toList(growable: false);
  }

  /// Builds a quiz session of up to [limit] questions with optional shuffling.
  List<QuizQuestion> buildSession({
    String? categoryId,
    QuizDifficulty? difficulty,
    QuizQuestionType? questionType,
    QuizMode mode = QuizMode.practice,
    Set<String>? mistakeBankIds,
    int limit = 10,
    bool shuffle = true,
    Random? random,
  }) {
    if (limit <= 0) return const <QuizQuestion>[];

    final pool = filterQuestions(
      categoryId: categoryId,
      difficulty: difficulty,
      questionType: questionType,
      mode: mode,
      mistakeBankIds: mistakeBankIds,
    ).toList(growable: true);

    if (shuffle && pool.length > 1) {
      pool.shuffle(random ?? Random());
    }

    return pool.take(limit).toList(growable: false);
  }

  /// Evaluates a list of [answers], computes scores/streaks/duration/XP, and updates mistake bank IDs.
  QuizEvaluation evaluateAttempt({
    required String attemptId,
    required QuizMode mode,
    required List<QuestionAnswerRecord> answers,
    required DateTime startedAt,
    DateTime? completedAt,
    String categoryId = 'all',
    QuizDifficulty? difficultyFilter,
    QuizQuestionType? questionTypeFilter,
    int? timeLimitSeconds,
    int previousStreak = 0,
    Set<String> previousMistakeBankIds = const <String>{},
  }) {
    final finishedAt = completedAt ?? startedAt;
    final rawDuration = finishedAt.difference(startedAt);
    final duration = rawDuration.isNegative ? Duration.zero : rawDuration;

    int correctCount = 0;
    int wrongCount = 0;
    int skippedCount = 0;
    int currentRun = 0;
    int maxRun = 0;
    int baseXp = 0;
    int speedBonusXp = 0;

    final updatedMistakes = Set<String>.from(previousMistakeBankIds);

    for (final record in answers) {
      if (record.wasSkipped) {
        skippedCount++;
      }

      if (record.isCorrect) {
        correctCount++;
        currentRun++;
        if (currentRun > maxRun) {
          maxRun = currentRun;
        }
        baseXp += record.difficulty.baseXp;
        updatedMistakes.remove(record.questionId);

        if (mode == QuizMode.timed &&
            record.timeSpentSeconds > 0 &&
            record.timeSpentSeconds <= 8) {
          speedBonusXp += 2;
        }
      } else {
        wrongCount++;
        currentRun = 0;
        updatedMistakes.add(record.questionId);
      }
    }

    final totalQuestions = answers.length;
    final accuracy = totalQuestions == 0 ? 0.0 : correctCount / totalQuestions;
    final accuracyPercent = (accuracy * 100).round();

    // Streak bonus: +5 XP for consecutive correct answers (2nd onward) + 20 XP perfect round bonus.
    int streakBonusXp = maxRun >= 2 ? (maxRun - 1) * 5 : 0;
    if (totalQuestions > 0 && correctCount == totalQuestions) {
      streakBonusXp += 20;
    }

    // Mode bonus: +25% base XP in Timed Challenge, or +5 XP per mastered mistake in Mistakes Review.
    final int modeBonusXp;
    if (mode == QuizMode.timed && baseXp > 0) {
      modeBonusXp = (baseXp * 0.25).round();
    } else if (mode == QuizMode.mistakesReview && correctCount > 0) {
      modeBonusXp = correctCount * 5;
    } else {
      modeBonusXp = 0;
    }

    final totalXpEarned = baseXp + streakBonusXp + speedBonusXp + modeBonusXp;

    final int updatedDailyStreak;
    if (totalQuestions == 0) {
      updatedDailyStreak = previousStreak;
    } else if (correctCount > 0) {
      updatedDailyStreak = previousStreak + 1;
    } else {
      updatedDailyStreak = 0;
    }

    final totalAnswerSeconds = answers.fold<int>(
      0,
      (sum, item) => sum + max(0, item.timeSpentSeconds),
    );
    final effectiveSeconds =
        duration.inSeconds > 0 ? duration.inSeconds : totalAnswerSeconds;
    final effectiveDuration = Duration(seconds: effectiveSeconds);
    final averageSecondsPerQuestion =
        totalQuestions == 0 ? 0.0 : effectiveSeconds / totalQuestions;

    final attempt = QuizAttempt(
      id: attemptId,
      mode: mode,
      categoryId: categoryId,
      difficultyFilter: difficultyFilter,
      questionTypeFilter: questionTypeFilter,
      startedAt: startedAt,
      completedAt: finishedAt,
      timeLimitSeconds: timeLimitSeconds,
      answers: List<QuestionAnswerRecord>.unmodifiable(answers),
      xpEarned: totalXpEarned,
    );

    return QuizEvaluation(
      attempt: attempt,
      totalQuestions: totalQuestions,
      correctCount: correctCount,
      wrongCount: wrongCount,
      skippedCount: skippedCount,
      accuracy: accuracy,
      accuracyPercent: accuracyPercent,
      maxAnswerStreak: maxRun,
      endingAnswerStreak: currentRun,
      updatedDailyStreak: updatedDailyStreak,
      baseXp: baseXp,
      streakBonusXp: streakBonusXp,
      speedBonusXp: speedBonusXp,
      modeBonusXp: modeBonusXp,
      totalXpEarned: totalXpEarned,
      duration: effectiveDuration,
      averageSecondsPerQuestion: averageSecondsPerQuestion,
      updatedMistakeBankIds: Set<String>.unmodifiable(updatedMistakes),
    );
  }

  /// Formats a [Duration] as `mm:ss` (or `Hh Mm Ss` when 1 hour or longer).
  static String formatDuration(Duration duration) {
    final totalSeconds = max(0, duration.inSeconds);
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    final mm = minutes.toString().padLeft(2, '0');
    final ss = seconds.toString().padLeft(2, '0');
    if (hours > 0) {
      return '${hours}h ${mm}m ${ss}s';
    }
    return '$mm:$ss';
  }

  /// Formats raw seconds as `mm:ss`.
  static String formatSeconds(int totalSeconds) {
    return formatDuration(Duration(seconds: max(0, totalSeconds)));
  }

  /// Formats a quiz score as `correct / total (percent%)`.
  static String formatScore(int correct, int total) {
    final pct = total <= 0 ? 0 : ((correct / total) * 100).round();
    return '$correct / $total ($pct%)';
  }

  /// Formats earned XP reward (e.g., `+145 XP`).
  static String formatEarnedXp(int xp) => '+$xp XP';

  /// Formats total XP with thousands separators (e.g., `1,250 XP`).
  static String formatTotalXp(int xp) {
    final digits = max(0, xp).toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }
    return '${buffer.toString()} XP';
  }

  /// Formats streak count cleanly (e.g., `1 day` vs `5 days`).
  static String formatStreak(int streak) {
    final safe = max(0, streak);
    return safe == 1 ? '1 day' : '$safe days';
  }
}
