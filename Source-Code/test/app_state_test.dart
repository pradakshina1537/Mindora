import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app_state.dart';
import 'package:mindora/models/learner_profile.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/models/quiz_question.dart';
import 'package:mindora/services/progress_storage_service.dart';

void main() {
  late ProgressStorageService storage;
  late DateTime fakeNow;
  late AppState appState;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    storage = await ProgressStorageService.create();
    fakeNow = DateTime(2026, 12, 24, 13, 0);
    appState = AppState(
      storage: storage,
      clock: () => fakeNow,
    );
    await appState.hydrate();
  });

  group('AppState hydration & authentication', () {
    test('registers profile with PIN, logs out, verifies PIN on login, and hydrates',
        () async {
      expect(appState.isHydrated, isTrue);
      expect(appState.isSignedIn, isFalse);

      final badPin = await appState.registerProfile(
        displayName: 'Aarav',
        pin: '12',
      );
      expect(badPin.success, isFalse);

      final reg = await appState.registerProfile(
        displayName: 'Aarav',
        avatar: LearnerAvatar.scholar,
        pin: '2468',
      );
      expect(reg.success, isTrue);
      expect(appState.isSignedIn, isTrue);
      expect(appState.activeProfile?.displayName, 'Aarav');

      await appState.toggleBookmark('topic_05_brihadisvara');
      await appState.markTopicStudied('topic_05_brihadisvara');
      await appState.setThemeMode(ThemeMode.dark);
      await appState.setTimerDurationSeconds(35);

      await appState.logout();
      expect(appState.isSignedIn, isFalse);
      expect(appState.bookmarks, isEmpty);

      final wrongPin = await appState.loginWithProfile(
        profileId: reg.profile!.id,
        pin: '0000',
      );
      expect(wrongPin.success, isFalse);

      final okLogin = await appState.loginWithProfile(
        profileId: reg.profile!.id,
        pin: '2468',
      );
      expect(okLogin.success, isTrue);
      expect(appState.bookmarks, <String>{'topic_05_brihadisvara'});
      expect(appState.studiedTopics, <String>{'topic_05_brihadisvara'});

      // Simulate cold restart hydration.
      final freshState = AppState(storage: storage, clock: () => fakeNow);
      await freshState.hydrate();
      expect(freshState.isSignedIn, isTrue);
      expect(freshState.activeProfile?.displayName, 'Aarav');
      expect(freshState.themeMode, ThemeMode.dark);
      expect(freshState.timerDurationSeconds, 35);
    });

    test('supports instant guest sign-in', () async {
      final res = await appState.loginAsGuest();
      expect(res.success, isTrue);
      expect(appState.activeProfile?.isGuest, isTrue);
      expect(appState.activeProfile?.hasPin, isFalse);
    });
  });

  group('AppState topic filtering & daily spotlights', () {
    test('filters topics by category, search query, and bookmarks', () async {
      await appState.loginAsGuest();
      expect(appState.filteredTopics.length, 36);

      appState.setCategoryFilter('indian_heritage');
      expect(appState.filteredTopics.length, 4);

      appState.setTopicSearchQuery('Thanjavur');
      expect(appState.filteredTopics.length, 1);
      expect(appState.filteredTopics.first.id, 'topic_05_brihadisvara');

      await appState.toggleBookmark('topic_05_brihadisvara');
      appState.clearTopicFilters();
      appState.setBookmarkedOnly(true);
      expect(appState.filteredTopics.length, 1);
      expect(appState.filteredTopics.first.id, 'topic_05_brihadisvara');
    });

    test('selects deterministic daily topic and fact spotlights that rotate by day',
        () {
      final topicDay1 =
          appState.selectDailyTopicSpotlight(DateTime(2026, 12, 24));
      final topicDay1Repeat =
          appState.selectDailyTopicSpotlight(DateTime(2026, 12, 24, 22, 30));
      final topicDay2 =
          appState.selectDailyTopicSpotlight(DateTime(2026, 12, 25));

      expect(topicDay1, isNotNull);
      expect(topicDay1, topicDay1Repeat);
      expect(topicDay1, isNot(topicDay2));

      final factDay1 = appState.selectDailyFactSpotlight(DateTime(2026, 12, 24));
      final factDay2 = appState.selectDailyFactSpotlight(DateTime(2026, 12, 25));
      expect(factDay1, isNotNull);
      expect(factDay1, isNot(factDay2));
    });
  });

  group('AppState rank titles, badges & quiz submission', () {
    test('computes rank titles across XP tiers', () {
      expect(AppState.rankTitleForXp(0), 'Curious Traveler');
      expect(AppState.rankTitleForXp(50), 'Heritage Apprentice');
      expect(AppState.rankTitleForXp(150), 'Monument Scholar');
      expect(AppState.rankTitleForXp(300), 'Archive Curator');
      expect(AppState.rankTitleForXp(600), 'Chronicle Keeper');
      expect(AppState.rankTitleForXp(1000), 'Grand Heritage Master');
    });

    test('updates XP, rank progress, streaks, mistakes, and unlocks badges',
        () async {
      await appState.registerProfile(displayName: 'Maya');
      expect(appState.rankTitle, 'Curious Traveler');
      expect(appState.nextRankTitle, 'Heritage Apprentice');
      expect(appState.xpToNextRank, 50);

      final result = await appState.recordQuizAnswers(
        attemptId: 'att_state_01',
        mode: QuizMode.timed,
        categoryId: 'indian_heritage',
        startedAt: fakeNow,
        completedAt: fakeNow.add(const Duration(seconds: 40)),
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_011',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.hard, // 25 base + 2 speed
            timeSpentSeconds: 6,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_012',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.hard, // 25 base + 2 speed
            timeSpentSeconds: 6,
          ),
        ],
      );

      // Total XP = 50 base + (5 + 20) streak + 4 speed + 13 timed bonus = 92 XP.
      expect(result.evaluation.totalXpEarned, 92);
      expect(appState.totalXp, 92);
      expect(appState.rankTitle, 'Heritage Apprentice');
      expect(appState.nextRankTitle, 'Monument Scholar');
      expect(appState.xpToNextRank, 58);
      expect(appState.currentStreak, 1);
      expect(appState.unlockedBadgeIds, contains('badge_first_journey'));
      expect(appState.unlockedBadgeIds, contains('badge_indian_scholar'));
      expect(
        result.newlyUnlocked.map((b) => b.id),
        containsAll(<String>['badge_first_journey', 'badge_indian_scholar']),
      );
    });
  });

  group('AppState mastery, improvement delta & benchmark leaderboard', () {
    test('calculates category mastery across studied topics and quizzes',
        () async {
      await appState.registerProfile(displayName: 'Kavya');

      await appState.markTopicStudied('topic_05_brihadisvara');
      await appState.markTopicStudied('topic_06_ajanta_ellora');

      await appState.recordQuizAnswers(
        attemptId: 'att_mastery_01',
        mode: QuizMode.practice,
        categoryId: 'indian_heritage',
        startedAt: fakeNow,
        completedAt: fakeNow.add(const Duration(seconds: 40)),
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_011',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_012',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
          ),
        ],
      );

      final mastery = appState.masteryForCategory('indian_heritage');
      expect(mastery.totalTopics, 4);
      expect(mastery.studiedTopics, 2);
      expect(mastery.totalQuestions, 10);
      expect(mastery.attemptsCount, 1);
      expect(mastery.bestAccuracyPercent, 100);
      // 0.5 studied * 40 + 1.0 accuracy * 60 = 80%
      expect(mastery.masteryPercent, 80);
      expect(mastery.masteryLabel, 'Proficient');

      expect(appState.categoryMasteries.length, 10);
      expect(appState.topMasteredCategories.first.category.id, 'indian_heritage');
    });

    test('calculates improvement delta between latest and previous attempts',
        () async {
      await appState.registerProfile(displayName: 'Rohan');

      final emptyDelta = appState.overallImprovementDelta;
      expect(emptyDelta.hasComparison, isFalse);
      expect(emptyDelta.formattedAccuracyDelta, 'New');

      await appState.recordQuizAnswers(
        attemptId: 'att_d1',
        mode: QuizMode.practice,
        categoryId: 'ancient_wonders',
        startedAt: fakeNow,
        completedAt: fakeNow.add(const Duration(seconds: 30)),
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_001',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.easy,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_002',
            selectedIndex: 2,
            correctIndex: 0,
            isCorrect: false,
            difficulty: QuizDifficulty.medium,
          ),
        ],
      );

      final singleDelta = appState.calculateImprovementDelta(
        categoryId: 'ancient_wonders',
      );
      expect(singleDelta.hasComparison, isFalse);
      expect(singleDelta.latestAccuracyPercent, 50);

      await appState.recordQuizAnswers(
        attemptId: 'att_d2',
        mode: QuizMode.timed,
        categoryId: 'ancient_wonders',
        startedAt: fakeNow.add(const Duration(minutes: 5)),
        completedAt: fakeNow.add(const Duration(minutes: 5, seconds: 25)),
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_001',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.easy,
            timeSpentSeconds: 5,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_002',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.medium,
            timeSpentSeconds: 6,
          ),
        ],
      );

      final delta = appState.calculateImprovementDelta(
        categoryId: 'ancient_wonders',
      );
      expect(delta.hasComparison, isTrue);
      expect(delta.previousAccuracyPercent, 50);
      expect(delta.latestAccuracyPercent, 100);
      expect(delta.accuracyDeltaPercent, 50);
      expect(delta.formattedAccuracyDelta, '+50%');
      expect(delta.isImproved, isTrue);
      expect(delta.xpDelta, greaterThan(0));
    });

    test('sorts offline benchmark scholar leaderboard across all sort modes',
        () async {
      await appState.registerProfile(displayName: 'Vikram');

      await appState.recordQuizAnswers(
        attemptId: 'att_lb_01',
        mode: QuizMode.timed,
        categoryId: 'indian_heritage',
        startedAt: fakeNow,
        completedAt: fakeNow.add(const Duration(seconds: 35)),
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_011',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.hard,
            timeSpentSeconds: 5,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_012',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.hard,
            timeSpentSeconds: 5,
          ),
        ],
      );

      final byXp = appState.getBenchmarkScholarLeaderboard(
        sortBy: LeaderboardSortMode.highestXp,
      );
      expect(byXp.length, 6);
      expect(byXp.first.displayName, 'Dr. Meera Iyer');
      expect(
        appState.activeLearnerLeaderboardRank(
          sortBy: LeaderboardSortMode.highestXp,
        ),
        isNotNull,
      );

      final byTime = appState.getBenchmarkScholarLeaderboard(
        sortBy: LeaderboardSortMode.fastestTime,
      );
      expect(byTime.first.displayName, 'Vikram');
      expect(byTime.first.durationSeconds, 35);

      final byAcc = appState.getBenchmarkScholarLeaderboard(
        sortBy: LeaderboardSortMode.highestAccuracy,
      );
      expect(byAcc.first.accuracyPercent, 100);

      final indianOnly = appState.getBenchmarkScholarLeaderboard(
        categoryId: 'indian_heritage',
      );
      expect(indianOnly.length, 2);
    });
  });
}
