import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/learner_profile.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/models/quiz_question.dart';
import 'package:mindora/services/quiz_engine.dart';

void main() {
  group('QuizEngine filtering & session building', () {
    final engine = QuizEngine();

    test('filters by category, difficulty, and question type', () {
      final filtered = engine.filterQuestions(
        categoryId: 'indian_heritage',
        difficulty: QuizDifficulty.medium,
        questionType: QuizQuestionType.multipleChoice,
      );

      expect(filtered, isNotEmpty);
      for (final q in filtered) {
        expect(q.category.id, 'indian_heritage');
        expect(q.difficulty, QuizDifficulty.medium);
        expect(q.type, QuizQuestionType.multipleChoice);
      }
    });

    test('filters exclusively by mistake bank IDs in mistakesReview mode', () {
      final mistakeIds = <String>{'qq_001', 'qq_014', 'qq_098'};
      final reviewPool = engine.filterQuestions(
        mode: QuizMode.mistakesReview,
        mistakeBankIds: mistakeIds,
      );

      expect(reviewPool.map((q) => q.id).toSet(), mistakeIds);

      final emptyReview = engine.filterQuestions(
        mode: QuizMode.mistakesReview,
        mistakeBankIds: const <String>{},
      );
      expect(emptyReview, isEmpty);
    });

    test('builds deterministic shuffled session bounded by limit', () {
      final s1 = engine.buildSession(
        categoryId: 'ancient_wonders',
        limit: 5,
        random: Random(42),
      );
      final s2 = engine.buildSession(
        categoryId: 'ancient_wonders',
        limit: 5,
        random: Random(42),
      );

      expect(s1.length, 5);
      expect(s1.map((q) => q.id).toList(), s2.map((q) => q.id).toList());
    });
  });

  group('QuizEngine evaluation, XP rewards & formatting', () {
    final engine = QuizEngine();

    test('computes score, streaks, XP rewards, duration, and mistake bank updates',
        () {
      final startedAt = DateTime.utc(2026, 12, 24, 12, 0, 0);
      final completedAt = DateTime.utc(2026, 12, 24, 12, 1, 25);

      final eval = engine.evaluateAttempt(
        attemptId: 'att_01',
        mode: QuizMode.timed,
        categoryId: 'indian_heritage',
        startedAt: startedAt,
        completedAt: completedAt,
        timeLimitSeconds: 20,
        previousStreak: 2,
        previousMistakeBankIds: const <String>{'qq_011', 'qq_999'},
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_011',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.easy, // +10 base, +2 speed
            timeSpentSeconds: 6,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_012',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.medium, // +15 base, +2 speed
            timeSpentSeconds: 7,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_014',
            selectedIndex: null,
            correctIndex: 0,
            isCorrect: false,
            difficulty: QuizDifficulty.hard,
            timeSpentSeconds: 20,
          ),
        ],
      );

      expect(eval.totalQuestions, 3);
      expect(eval.correctCount, 2);
      expect(eval.wrongCount, 1);
      expect(eval.skippedCount, 1);
      expect(eval.accuracyPercent, 67);
      expect(eval.maxAnswerStreak, 2);
      expect(eval.endingAnswerStreak, 0);
      expect(eval.updatedDailyStreak, 3);

      // Base: 10 + 15 = 25; Streak (run=2): 5; Speed (2 fast): 4; Timed (+25% of 25): 6 -> 40.
      expect(eval.baseXp, 25);
      expect(eval.streakBonusXp, 5);
      expect(eval.speedBonusXp, 4);
      expect(eval.modeBonusXp, 6);
      expect(eval.totalXpEarned, 40);

      expect(eval.durationSeconds, 85);
      expect(eval.formattedDuration, '01:25');
      expect(eval.formattedScore, '2 / 3 (67%)');
      expect(eval.formattedXp, '+40 XP');

      // qq_011 cleared on correct answer; qq_014 added on miss; qq_999 retained.
      expect(eval.updatedMistakeBankIds, <String>{'qq_999', 'qq_014'});

      final entry = eval.toScoreboardEntry(
        learner: LearnerProfile(id: 'u1', displayName: 'Aarav'),
      );
      expect(entry.score, 2);
      expect(entry.xpEarned, 40);
      expect(entry.durationSeconds, 85);
    });

    test('awards perfect-round bonus and mistakesReview mastery bonus', () {
      final startedAt = DateTime.utc(2026, 12, 24, 12, 0, 0);
      final completedAt = DateTime.utc(2026, 12, 24, 12, 0, 30);

      final eval = engine.evaluateAttempt(
        attemptId: 'att_02',
        mode: QuizMode.mistakesReview,
        startedAt: startedAt,
        completedAt: completedAt,
        previousMistakeBankIds: const <String>{'qq_001', 'qq_002'},
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_001',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.easy, // +10
            timeSpentSeconds: 10,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_002',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.medium, // +15
            timeSpentSeconds: 20,
          ),
        ],
      );

      // Base: 25; Streak (run=2 -> +5, perfect -> +20) = 25; MistakesReview (2 * 5) = 10 -> 60.
      expect(eval.baseXp, 25);
      expect(eval.streakBonusXp, 25);
      expect(eval.modeBonusXp, 10);
      expect(eval.totalXpEarned, 60);
      expect(eval.updatedMistakeBankIds, isEmpty);
    });

    test('formatting helpers handle durations, XP, scores, and streaks', () {
      expect(QuizEngine.formatDuration(const Duration(seconds: 5)), '00:05');
      expect(QuizEngine.formatDuration(const Duration(minutes: 2, seconds: 9)), '02:09');
      expect(QuizEngine.formatDuration(const Duration(hours: 1, minutes: 3, seconds: 7)), '1h 03m 07s');
      expect(QuizEngine.formatSeconds(75), '01:15');
      expect(QuizEngine.formatScore(8, 10), '8 / 10 (80%)');
      expect(QuizEngine.formatScore(0, 0), '0 / 0 (0%)');
      expect(QuizEngine.formatEarnedXp(120), '+120 XP');
      expect(QuizEngine.formatTotalXp(1250), '1,250 XP');
      expect(QuizEngine.formatStreak(1), '1 day');
      expect(QuizEngine.formatStreak(5), '5 days');
    });
  });
}
