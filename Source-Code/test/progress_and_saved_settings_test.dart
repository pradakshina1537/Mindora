import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app.dart';
import 'package:mindora/app/app_state.dart';
import 'package:mindora/app/home_shell.dart';
import 'package:mindora/app/theme.dart';
import 'package:mindora/data/quiz_question_data.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/screens/flashcard_screen.dart';
import 'package:mindora/screens/login_screen.dart';
import 'package:mindora/screens/progress_screen.dart';
import 'package:mindora/screens/quiz_runner_screen.dart';
import 'package:mindora/screens/saved_settings_screen.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/category_mastery_card.dart';
import 'package:mindora/widgets/score_trend_chart.dart';

void main() {
  Future<AppState> createSignedInState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    await state.registerProfile(displayName: 'Kavya');
    return state;
  }

  group('ScoreTrendChart, CategoryMasteryCard & ProgressScreen', () {
    testWidgets(
        'renders summary metric cards, ScoreTrendChart for last 10 attempts, CategoryMasteryCard, and history',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      final q = quizQuestionsData.first;
      final baseTime = DateTime.utc(2026, 12, 24, 10, 0);

      for (int i = 0; i < 3; i++) {
        await state.recordQuizAnswers(
          attemptId: 'att_prog_$i',
          mode: QuizMode.practice,
          categoryId: 'ancient_wonders',
          startedAt: baseTime.add(Duration(minutes: i * 10)),
          completedAt: baseTime.add(Duration(minutes: i * 10, seconds: 25)),
          answers: <QuestionAnswerRecord>[
            QuestionAnswerRecord(
              questionId: q.id,
              selectedIndex: q.correctIndex,
              correctIndex: q.correctIndex,
              isCorrect: true,
              difficulty: q.difficulty,
            ),
          ],
        );
      }

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: ProgressScreen(appState: state),
          ),
        ),
      );

      expect(find.byKey(const Key('progress_summary_metrics')), findsOneWidget);
      expect(find.byType(ScoreTrendChart), findsOneWidget);
      expect(find.byKey(const Key('score_trend_canvas')), findsOneWidget);
      expect(find.text('Last 3 runs'), findsOneWidget);

      final masteryCard =
          find.byKey(const Key('category_mastery_card_ancient_wonders'));
      await tester.scrollUntilVisible(
        masteryCard,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.byType(CategoryMasteryCard), findsWidgets);
      expect(masteryCard, findsOneWidget);

      final historyTile = find.byKey(const Key('history_attempt_att_prog_2'));
      await tester.scrollUntilVisible(
        historyTile,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(historyTile, findsOneWidget);
    });
  });

  group('SavedSettingsScreen & HeritageQuizApp wiring', () {
    testWidgets(
        'renders profile summary, bookmarks, Mistake Bank, Flashcards, ThemeMode, timer selector, and reset dialog',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      await state.toggleBookmark('topic_01_giza');

      final qMissed = quizQuestionsData[2];
      final now = DateTime.utc(2026, 12, 24, 15, 20);
      await state.recordQuizAnswers(
        attemptId: 'att_mistake_1',
        mode: QuizMode.practice,
        startedAt: now,
        completedAt: now.add(const Duration(seconds: 20)),
        answers: <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: qMissed.id,
            selectedIndex: (qMissed.correctIndex + 1) % 4,
            correctIndex: qMissed.correctIndex,
            isCorrect: false,
            difficulty: qMissed.difficulty,
          ),
        ],
      );

      await tester.pumpWidget(HeritageQuizApp(appState: state));
      await tester.pumpAndSettle();

      // Verify reactive app wiring shows HomeShell when signed in.
      expect(find.byType(HomeShell), findsOneWidget);

      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();

      expect(find.byType(SavedSettingsScreen), findsOneWidget);
      expect(find.byKey(const Key('saved_profile_summary_card')), findsOneWidget);
      expect(find.text('Great Pyramid of Giza'), findsWidgets);

      // Launch Flashcards from SavedSettingsScreen.
      await tester.tap(find.byKey(const Key('saved_flashcards_button')));
      await tester.pumpAndSettle();
      expect(find.byType(FlashcardScreen), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Launch Mistake Bank review from SavedSettingsScreen.
      await tester.tap(find.byKey(const Key('saved_mistake_bank_button')));
      await tester.pumpAndSettle();
      expect(find.byType(QuizRunnerScreen), findsOneWidget);
      expect(find.text('Mistake Bank Review'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Change ThemeMode and Timer Duration.
      final listScrollable = find.descendant(
        of: find.byType(SavedSettingsScreen),
        matching: find.byType(Scrollable),
      ).first;
      final resetBtn = find.byKey(const Key('saved_reset_progress_button'));
      await tester.scrollUntilVisible(
        resetBtn,
        250,
        scrollable: listScrollable,
      );
      await tester.ensureVisible(find.text('Dark'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(state.themeMode, ThemeMode.dark);
      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.themeMode, ThemeMode.dark);

      final timer45 = find.byKey(const Key('timer_option_45'));
      await tester.ensureVisible(timer45);
      await tester.pumpAndSettle();
      await tester.tap(timer45);
      await tester.pumpAndSettle();
      expect(state.timerDurationSeconds, 45);

      // Reset progress confirmation dialog.
      await tester.ensureVisible(resetBtn);
      await tester.pumpAndSettle();
      await tester.tap(resetBtn);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('reset_progress_dialog')), findsOneWidget);

      await tester.tap(find.byKey(const Key('reset_confirm_button')));
      await tester.pumpAndSettle();
      expect(state.bookmarks, isEmpty);
      expect(state.mistakeBankIds, isEmpty);
      expect(state.quizAttempts, isEmpty);

      // Switch profile / sign out switches reactively back to LoginScreen.
      await tester.scrollUntilVisible(
        find.byKey(const Key('saved_switch_profile_button')),
        -250,
        scrollable: listScrollable,
      );
      await tester.tap(find.byKey(const Key('saved_switch_profile_button')));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });
  });
}
