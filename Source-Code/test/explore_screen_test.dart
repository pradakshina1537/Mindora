import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app.dart';
import 'package:mindora/app/app_state.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/daily_spotlight_card.dart';

void main() {
  Future<AppState> createSignedInState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    await state.registerProfile(displayName: 'Explorer');
    return state;
  }

  group('ExploreScreen features', () {
    testWidgets(
        'renders saved count pill, flashcards deck launcher, DailySpotlightCard, and category chips',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      await tester.pumpWidget(MindoraApp(appState: state));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('saved_count_pill')), findsOneWidget);
      expect(find.text('0 Saved'), findsOneWidget);
      expect(find.byKey(const Key('flashcards_deck_launcher')), findsOneWidget);
      expect(find.byType(DailySpotlightCard), findsOneWidget);

      await state.toggleBookmark('topic_01_giza');
      await tester.pumpAndSettle();
      expect(find.text('1 Saved'), findsOneWidget);

      // Tapping saved count pill navigates to Saved tab.
      await tester.tap(find.byKey(const Key('saved_count_pill')));
      await tester.pumpAndSettle();
      expect(find.text('Saved Topics'), findsOneWidget);
      expect(find.text('Great Pyramid of Giza'), findsWidgets);
    });

    testWidgets(
        'supports live search across topics, facts, and eras plus category chips',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      await tester.pumpWidget(MindoraApp(appState: state));
      await tester.pumpAndSettle();

      final exploreScrollable = find
          .descendant(
            of: find.byKey(const Key('explore_list_view')),
            matching: find.byType(Scrollable),
          )
          .first;

      final searchFinder = find.byKey(const Key('explore_search_field'));
      await tester.scrollUntilVisible(
        searchFinder,
        200,
        scrollable: exploreScrollable,
      );

      // Live search by era ("1010 CE" -> Brihadisvara Temple).
      await tester.enterText(searchFinder, '1010 CE');
      await tester.pumpAndSettle();
      expect(find.text('Curated Topics (1)'), findsOneWidget);
      expect(find.text('Brihadisvara Temple of Thanjavur'), findsOneWidget);

      // Live search by fact text ("terracotta" -> Petra, Golconda, Pompeii).
      await tester.enterText(searchFinder, 'terracotta');
      await tester.pumpAndSettle();
      expect(state.filteredTopics.length, 3);
      expect(
        find.text('Curated Topics (${state.filteredTopics.length})'),
        findsOneWidget,
      );
      expect(find.text('Rock-Cut City of Petra'), findsOneWidget);

      // Clear search and filter by category chip.
      await tester.tap(find.byKey(const Key('explore_search_clear')));
      await tester.pumpAndSettle();
      expect(find.text('Curated Topics (36)'), findsOneWidget);

      final chipFinder = find.byKey(const Key('category_chip_ancient_wonders'));
      await tester.ensureVisible(chipFinder);
      await tester.tap(chipFinder);
      await tester.pumpAndSettle();
      expect(find.text('Curated Topics (4)'), findsOneWidget);
    });

    testWidgets('launches FlashcardScreen, flips card, and marks Got It',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      await tester.pumpWidget(MindoraApp(appState: state));
      await tester.pumpAndSettle();

      final launchFinder = find.byKey(const Key('launch_flashcards_button'));
      await tester.ensureVisible(launchFinder);
      await tester.tap(launchFinder);
      await tester.pumpAndSettle();

      expect(find.text('Mastered 0 of 72'), findsOneWidget);
      expect(find.text('Study Card'), findsOneWidget);

      await tester.tap(find.byKey(const Key('flashcard_flip_area')));
      await tester.pumpAndSettle();
      expect(find.text('Answer & Context'), findsOneWidget);

      await tester.tap(find.byKey(const Key('flashcard_got_it_button')));
      await tester.pumpAndSettle();
      expect(find.text('Mastered 1 of 72'), findsOneWidget);
    });
  });
}
