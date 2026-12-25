import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app_state.dart';
import 'package:mindora/app/theme.dart';
import 'package:mindora/data/quiz_question_data.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/screens/quiz_runner_screen.dart';
import 'package:mindora/screens/quiz_setup_screen.dart';
import 'package:mindora/screens/result_screen.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/feedback_banner.dart';

void main() {
  Future<AppState> createSignedInState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    await state.registerProfile(displayName: 'Vikram');
    return state;
  }

  group('FeedbackBanner widget', () {
    testWidgets(
        'renders correct, incorrect, and timedOut banners in light and dark themes',
        (WidgetTester tester) async {
      for (final theme in <ThemeData>[AppTheme.light, AppTheme.dark]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(
              body: Column(
                children: <Widget>[
                  FeedbackBanner(
                    status: FeedbackStatus.correct,
                    explanation: 'Great historical insight.',
                  ),
                  FeedbackBanner(
                    status: FeedbackStatus.incorrect,
                    correctAnswer: 'Rajaraja Chola I',
                    explanation: 'Built in 1010 CE.',
                  ),
                  FeedbackBanner(
                    status: FeedbackStatus.timedOut,
                    correctAnswer: 'Petra',
                    explanation: 'Carved in Jordan.',
                  ),
                ],
              ),
            ),
          ),
        );

        expect(find.text('Correct!'), findsOneWidget);
        expect(find.text('Incorrect'), findsOneWidget);
        expect(find.text("Time's Up!"), findsOneWidget);
        expect(find.text('Correct answer: Rajaraja Chola I'), findsOneWidget);
        expect(find.text('Correct answer: Petra'), findsOneWidget);
      }
    });
  });

  group('QuizSetupScreen', () {
    testWidgets(
        'allows picking category/mixed, mode, difficulty, and count (10, 20, 30) and launches QuizRunnerScreen',
        (WidgetTester tester) async {
      final state = await createSignedInState();

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: QuizSetupScreen(appState: state),
          ),
        ),
      );

      expect(find.text('10 Questions'), findsOneWidget);
      expect(find.text('20 Questions'), findsOneWidget);
      expect(find.text('30 Questions'), findsOneWidget);

      await tester.tap(find.text('Timed Challenge'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('20 Questions'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('difficulty_chip_easy')));
      await tester.pumpAndSettle();

      final startBtn = find.byKey(const Key('quiz_setup_start_button'));
      await tester.scrollUntilVisible(
        startBtn,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(startBtn);
      await tester.tap(startBtn);
      await tester.pumpAndSettle();

      expect(find.byType(QuizRunnerScreen), findsOneWidget);
      expect(find.byKey(const Key('quiz_countdown_timer')), findsOneWidget);
    });
  });

  group('QuizRunnerScreen gameplay & timer', () {
    testWidgets(
        'shows progress, live streak badge, clue toggle, immediate FeedbackBanner, and completes to ResultScreen',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      final questions = quizQuestionsData.take(2).toList();

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: QuizRunnerScreen(
            appState: state,
            questions: questions,
            mode: QuizMode.practice,
            title: 'Ancient Wonders',
          ),
        ),
      );

      expect(find.text('Question 1 of 2'), findsOneWidget);
      expect(find.text('Streak 0'), findsOneWidget);

      // Toggle clue on and off.
      await tester.tap(find.byKey(const Key('quiz_clue_toggle_button')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('quiz_clue_box')), findsOneWidget);
      expect(find.text('Hide Clue'), findsOneWidget);

      // Answer Question 1 correctly.
      final q1Opt = find.byKey(Key('quiz_option_${questions[0].correctIndex}'));
      await tester.ensureVisible(q1Opt);
      await tester.tap(q1Opt);
      await tester.pumpAndSettle();

      expect(find.text('Streak 1'), findsOneWidget);
      expect(
        find.byKey(const Key('feedback_banner_correct')),
        findsOneWidget,
      );
      expect(find.text(questions[0].explanation), findsOneWidget);

      // Advance to Question 2.
      final nextBtn = find.byKey(const Key('quiz_next_button'));
      await tester.ensureVisible(nextBtn);
      await tester.tap(nextBtn);
      await tester.pumpAndSettle();

      expect(find.text('Question 2 of 2'), findsOneWidget);

      // Answer Question 2 incorrectly.
      final wrongIdx = (questions[1].correctIndex + 1) % 4;
      final q2Opt = find.byKey(Key('quiz_option_$wrongIdx'));
      await tester.ensureVisible(q2Opt);
      await tester.tap(q2Opt);
      await tester.pumpAndSettle();

      expect(find.text('Streak 0'), findsOneWidget);
      expect(
        find.byKey(const Key('feedback_banner_incorrect')),
        findsOneWidget,
      );

      // Finish quiz -> ResultScreen + persisted in AppState.
      final finishBtn = find.byKey(const Key('quiz_next_button'));
      await tester.ensureVisible(finishBtn);
      await tester.tap(finishBtn);
      await tester.pumpAndSettle();

      expect(find.byType(ResultScreen), findsOneWidget);
      expect(find.text('1 / 2'), findsOneWidget);
      expect(find.text('50% Accuracy'), findsOneWidget);
      expect(state.quizAttempts.length, 1);
      expect(state.mistakeBankIds, contains(questions[1].id));
    });

    testWidgets('per-question countdown timer expires into timedOut FeedbackBanner',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      final questions = quizQuestionsData.take(1).toList();

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: QuizRunnerScreen(
            appState: state,
            questions: questions,
            mode: QuizMode.timed,
            perQuestionSeconds: 2,
          ),
        ),
      );

      expect(find.text('2s'), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.byKey(const Key('feedback_banner_timedOut')),
      );
      expect(
        find.byKey(const Key('feedback_banner_timedOut')),
        findsOneWidget,
      );
      expect(find.text("Time's Up!"), findsOneWidget);
    });
  });
}
