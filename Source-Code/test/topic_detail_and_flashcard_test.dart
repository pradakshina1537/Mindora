import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app_state.dart';
import 'package:mindora/app/theme.dart';
import 'package:mindora/data/heritage_topics_data.dart';
import 'package:mindora/screens/flashcard_screen.dart';
import 'package:mindora/screens/quiz_screen.dart';
import 'package:mindora/screens/topic_detail_screen.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/fact_example_tile.dart';

void main() {
  Future<AppState> createSignedInState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    await state.registerProfile(displayName: 'Meera');
    return state;
  }

  group('TopicDetailScreen', () {
    testWidgets(
        'renders FactExampleTile cards, bookmark toggle, studied marking, flashcards shortcut, and Practice This Topic',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      final topic = heritageTopicsData[4]; // Brihadisvara Temple (2 facts)

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: TopicDetailScreen(topic: topic, appState: state),
        ),
      );

      expect(find.text(topic.title), findsOneWidget);
      expect(find.byType(FactExampleTile), findsWidgets);
      expect(
        find.byKey(Key('fact_example_tile_${topic.facts[0].id}')),
        findsOneWidget,
      );
      expect(find.text(topic.facts.first.example), findsOneWidget);
      expect(find.text(topic.facts.first.historicalContext), findsOneWidget);

      // Bookmark toggle persists to AppState.
      await tester.tap(find.byKey(const Key('topic_detail_bookmark_button')));
      await tester.pumpAndSettle();
      expect(state.bookmarks.contains(topic.id), isTrue);

      // Studied topic marking persists to AppState.
      await tester.ensureVisible(
        find.byKey(const Key('topic_detail_studied_button')),
      );
      await tester.tap(find.byKey(const Key('topic_detail_studied_button')));
      await tester.pumpAndSettle();
      expect(state.studiedTopics.contains(topic.id), isTrue);
      expect(find.byKey(const Key('topic_studied_badge')), findsOneWidget);

      // Topic Flashcards shortcut navigates to FlashcardScreen.
      final flashcardsBtn =
          find.byKey(const Key('topic_detail_flashcards_button'));
      await tester.ensureVisible(flashcardsBtn);
      await tester.tap(flashcardsBtn);
      await tester.pumpAndSettle();
      expect(find.byType(FlashcardScreen), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Practice This Topic action navigates to QuizScreen.
      await tester.drag(find.byType(ListView), const Offset(0, 300));
      await tester.pumpAndSettle();
      final practiceBtn =
          find.byKey(const Key('topic_detail_practice_button'));
      await tester.tap(practiceBtn);
      await tester.pumpAndSettle();
      expect(find.byType(QuizScreen), findsOneWidget);
      expect(find.text('Topic Practice'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Scroll down to verify the second FactExampleTile renders cleanly.
      final secondTileFinder =
          find.byKey(Key('fact_example_tile_${topic.facts[1].id}'));
      await tester.scrollUntilVisible(
        secondTileFinder,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(secondTileFinder, findsOneWidget);
    });
  });

  group('FlashcardScreen spaced repetition & +15 Bonus XP', () {
    testWidgets(
        'flips cards, re-queues on Review Again, tracks progress, and awards +15 Bonus XP on completion',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      final topic = heritageTopicsData.first; // 2 facts
      expect(state.totalXp, 0);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: FlashcardScreen(
            title: topic.title,
            facts: topic.facts,
            appState: state,
          ),
        ),
      );

      final firstFact = topic.facts[0];
      final secondFact = topic.facts[1];

      expect(find.text('Progress: 0 / 2 mastered'), findsOneWidget);
      expect(find.text('Remaining: 2'), findsOneWidget);
      expect(find.text(firstFact.title), findsOneWidget);

      // Flip card 1 to reveal Answer & Context.
      await tester.tap(find.byKey(const Key('flashcard_flip_area')));
      await tester.pumpAndSettle();
      expect(find.text('Answer & Context'), findsOneWidget);
      expect(find.text(firstFact.factText), findsOneWidget);

      // Review Again re-queues card 1 behind card 2.
      await tester.tap(find.byKey(const Key('flashcard_review_again_button')));
      await tester.pumpAndSettle();
      expect(find.text('Progress: 0 / 2 mastered'), findsOneWidget);
      expect(find.text('Remaining: 2'), findsOneWidget);
      expect(find.text(secondFact.title), findsOneWidget);

      // Mark card 2 Got It -> mastered = 1, remaining = 1 (card 1 returns).
      await tester.tap(find.byKey(const Key('flashcard_got_it_button')));
      await tester.pumpAndSettle();
      expect(find.text('Progress: 1 / 2 mastered'), findsOneWidget);
      expect(find.text('Remaining: 1'), findsOneWidget);
      expect(find.text(firstFact.title), findsOneWidget);

      // Mark card 1 Got It -> completes deck and awards +15 Bonus XP.
      await tester.tap(find.byKey(const Key('flashcard_got_it_button')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('flashcard_completion_card')), findsOneWidget);
      expect(find.text('+15 Bonus XP Earned'), findsOneWidget);
      expect(state.totalXp, 15);
      expect(state.storage.loadXp(userId: state.activeUserId), 15);
    });
  });
}
