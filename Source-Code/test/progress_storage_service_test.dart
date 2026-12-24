import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/models/learner_profile.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/models/quiz_question.dart';
import 'package:mindora/models/user_progress.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/services/quiz_engine.dart';

void main() {
  late ProgressStorageService storage;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    storage = await ProgressStorageService.create();
  });

  group('ProgressStorageService profiles & active user ID', () {
    test('persists multiple profiles, active user ID, and deletion', () async {
      final p1 = LearnerProfile(
        id: 'u_aarav',
        displayName: 'Aarav',
        avatar: LearnerAvatar.scholar,
        pin: '1234',
        createdAt: DateTime.utc(2026, 12, 24),
      );
      final guest = LearnerProfile.guest(
        id: 'u_guest',
        createdAt: DateTime.utc(2026, 12, 24),
      );

      await storage.upsertProfile(p1);
      await storage.upsertProfile(guest);
      await storage.saveActiveUserId('u_aarav');

      expect(storage.loadProfiles().length, 2);
      expect(storage.loadActiveUserId(), 'u_aarav');
      expect(storage.loadActiveProfile()?.displayName, 'Aarav');

      await storage.deleteProfile('u_aarav');
      expect(storage.loadProfiles().length, 1);
      expect(storage.loadActiveUserId(), isNull);
    });
  });

  group('ProgressStorageService user state persistence', () {
    test('persists bookmarks, studied topics, mistakes, XP, and streaks per user',
        () async {
      await storage.saveActiveUserId('u1');

      expect(await storage.toggleBookmark('topic_01_giza'), isTrue);
      expect(await storage.toggleBookmark('topic_05_brihadisvara'), isTrue);
      expect(await storage.toggleBookmark('topic_01_giza'), isFalse);
      expect(storage.loadBookmarks(), <String>{'topic_05_brihadisvara'});

      await storage.markTopicStudied('topic_05_brihadisvara');
      await storage.markTopicStudied('topic_06_ajanta_ellora');
      expect(
        storage.loadStudiedTopics(),
        <String>{'topic_05_brihadisvara', 'topic_06_ajanta_ellora'},
      );

      await storage.updateMistakes(add: const <String>{'qq_003', 'qq_014'});
      await storage.updateMistakes(remove: const <String>{'qq_003'});
      expect(storage.loadMistakes(), <String>{'qq_014'});

      expect(await storage.addXp(50), 50);
      expect(await storage.addXp(25), 75);
      await storage.saveStreaks(currentStreak: 4, bestStreak: 7);
      expect(storage.loadXp(), 75);
      expect(storage.loadCurrentStreak(), 4);
      expect(storage.loadBestStreak(), 7);

      // Re-create from same SharedPreferences to ensure persistence survives restart.
      final reloaded = await ProgressStorageService.create();
      expect(reloaded.loadBookmarks(userId: 'u1'), <String>{'topic_05_brihadisvara'});
      expect(reloaded.loadXp(userId: 'u1'), 75);
      expect(reloaded.loadBestStreak(userId: 'u1'), 7);
    });

    test('records quiz attempts and evaluation results atomically', () async {
      final learner = LearnerProfile(
        id: 'u_maya',
        displayName: 'Maya',
        avatar: LearnerAvatar.artisan,
      );
      await storage.upsertProfile(learner);
      await storage.saveActiveUserId(learner.id);

      final engine = QuizEngine();
      final eval = engine.evaluateAttempt(
        attemptId: 'att_100',
        mode: QuizMode.timed,
        categoryId: 'indian_heritage',
        startedAt: DateTime.utc(2026, 12, 24, 13, 0, 0),
        completedAt: DateTime.utc(2026, 12, 24, 13, 0, 45),
        previousStreak: 1,
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_011',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.easy,
            timeSpentSeconds: 5,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_014',
            selectedIndex: 2,
            correctIndex: 0,
            isCorrect: false,
            difficulty: QuizDifficulty.hard,
            timeSpentSeconds: 18,
          ),
        ],
      );

      await storage.recordQuizEvaluation(eval, learner: learner);

      expect(storage.loadQuizAttempts().length, 1);
      expect(storage.loadQuizAttempts().first.id, 'att_100');
      expect(storage.loadMistakes(), <String>{'qq_014'});
      expect(storage.loadXp(), eval.totalXpEarned);
      expect(storage.loadCurrentStreak(), 2);
      expect(storage.loadActiveProfile()?.totalXp, eval.totalXpEarned);
      expect(storage.loadScoreboard().length, 1);
    });
  });

  group('ProgressStorageService theme & timer duration', () {
    test('persists theme mode and timer duration across settings', () async {
      expect(storage.loadThemeMode(), ThemeMode.system);
      expect(
        storage.loadTimerDurationSeconds(),
        ProgressStorageService.defaultTimerDurationSeconds,
      );

      await storage.saveThemeMode(ThemeMode.dark);
      await storage.saveTimerDurationSeconds(45);

      expect(storage.loadThemeMode(), ThemeMode.dark);
      expect(storage.loadTimerDurationSeconds(), 45);
      expect(storage.loadTimerDuration(), const Duration(seconds: 45));
      expect(storage.loadSettings().themeMode, ThemeMode.dark);
      expect(storage.loadSettings().secondsPerQuestion, 45);

      await storage.saveSettings(
        const AppSettings(
          themeMode: ThemeMode.light,
          questionsPerQuiz: 15,
          timerEnabled: false,
          secondsPerQuestion: 30,
        ),
      );
      expect(storage.loadThemeMode(), ThemeMode.light);
      expect(storage.loadTimerDurationSeconds(), 30);
    });
  });
}
