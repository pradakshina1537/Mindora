import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app_state.dart';
import 'package:mindora/app/theme.dart';
import 'package:mindora/data/quiz_question_data.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/models/quiz_question.dart';
import 'package:mindora/screens/quiz_results_screen.dart';
import 'package:mindora/screens/quiz_runner_screen.dart';
import 'package:mindora/screens/scoreboard_screen.dart';
import 'package:mindora/services/progress_storage_service.dart';

void main() {
  Future<AppState> createSignedInState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    await state.registerProfile(displayName: 'Ananya');
    return state;
  }

  group('QuizResultsScreen', () {
    testWidgets(
        'displays score, accuracy, XP, duration, previous-best comparison, expandable review, and Retry Missed Questions',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      final q1 = quizQuestionsData[0];
      final q2 = quizQuestionsData[1];
      final now = DateTime.utc(2026, 12, 24, 15, 0);

      final outcome = await state.recordQuizAnswers(
        attemptId: 'att_res_1',
        mode: QuizMode.timed,
        categoryId: 'ancient_wonders',
        startedAt: now,
        completedAt: now.add(const Duration(seconds: 45)),
        answers: <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: q1.id,
            selectedIndex: q1.correctIndex,
            correctIndex: q1.correctIndex,
            isCorrect: true,
            difficulty: q1.difficulty,
            timeSpentSeconds: 7,
          ),
          QuestionAnswerRecord(
            questionId: q2.id,
            selectedIndex: (q2.correctIndex + 1) % 4,
            correctIndex: q2.correctIndex,
            isCorrect: false,
            difficulty: q2.difficulty,
            timeSpentSeconds: 18,
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: QuizResultsScreen(
            score: 1,
            total: 2,
            appState: state,
            questions: <QuizQuestion>[q1, q2],
            evaluation: outcome.evaluation,
            newlyUnlockedBadges: outcome.newlyUnlocked,
            previousBestAccuracyPercent: 40,
          ),
        ),
      );

      expect(find.text('1 / 2'), findsOneWidget);
      expect(find.text('50% Accuracy'), findsOneWidget);
      expect(find.text(outcome.evaluation.formattedXp), findsOneWidget);
      expect(find.text('00:45'), findsOneWidget);
      expect(
        find.text('New Personal Best! +10% over previous best (40%)'),
        findsOneWidget,
      );

      // Expand answer review for missed question.
      final reviewTile = find.byKey(Key('answer_review_tile_${q2.id}'));
      await tester.scrollUntilVisible(
        reviewTile,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(reviewTile);
      await tester.tap(reviewTile);
      await tester.pumpAndSettle();
      expect(find.text('Correct Answer: ${q2.correctAnswer}'), findsOneWidget);
      expect(find.text(q2.explanation), findsOneWidget);

      // Retry Missed Questions launches QuizRunnerScreen with only q2.
      final retryBtn = find.byKey(const Key('results_retry_missed_button'));
      await tester.scrollUntilVisible(
        retryBtn,
        -200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(retryBtn);
      await tester.tap(retryBtn);
      await tester.pumpAndSettle();

      expect(find.byType(QuizRunnerScreen), findsOneWidget);
      expect(find.text('Retry Missed Questions'), findsOneWidget);
      expect(find.text('Question 1 of 1'), findsOneWidget);
    });
  });

  group('ScoreboardScreen', () {
    testWidgets(
        'renders XP rank card, sortable Leaderboard (XP, Accuracy, Quizzes), Top Runs, and Badges grid',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      final q1 = quizQuestionsData[10];
      final now = DateTime.utc(2026, 12, 24, 15, 5);

      await state.recordQuizAnswers(
        attemptId: 'att_sb_1',
        mode: QuizMode.practice,
        categoryId: 'indian_heritage',
        startedAt: now,
        completedAt: now.add(const Duration(seconds: 30)),
        answers: <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: q1.id,
            selectedIndex: q1.correctIndex,
            correctIndex: q1.correctIndex,
            isCorrect: true,
            difficulty: q1.difficulty,
            timeSpentSeconds: 10,
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: ScoreboardScreen(appState: state),
          ),
        ),
      );

      expect(find.byKey(const Key('scoreboard_rank_card')), findsOneWidget);
      expect(find.text('Benchmark Scholar Leaderboard'), findsOneWidget);
      expect(find.text('Dr. Meera Iyer'), findsOneWidget);

      // Sort by Accuracy and Quizzes.
      await tester.tap(find.text('Accuracy'));
      await tester.pumpAndSettle();
      expect(find.text('100% accuracy'), findsNothing); // formatted with quizzes

      await tester.tap(find.text('Quizzes'));
      await tester.pumpAndSettle();

      // Scroll down to Top Runs History and Badges Grid.
      final badgesGrid = find.byKey(const Key('scoreboard_badges_grid'));
      await tester.scrollUntilVisible(
        badgesGrid,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Top Runs History'), findsOneWidget);
      expect(badgesGrid, findsOneWidget);
      expect(find.byKey(const Key('badge_grid_card_badge_first_journey')),
          findsOneWidget);
    });
  });
}
