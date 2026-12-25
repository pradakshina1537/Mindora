import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app.dart';
import 'package:mindora/app/app_state.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/heritage_logo.dart';

void main() {
  Future<AppState> createSignedInState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    await state.registerProfile(displayName: 'Aarav');
    return state;
  }

  group('HomeShell 5-destination NavigationBar & IndexedStack', () {
    testWidgets(
        'renders Explore, Quiz, Scores, Progress, and Saved tabs with IndexedStack',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      await tester.pumpWidget(MindoraApp(appState: state));
      await tester.pumpAndSettle();

      expect(find.byType(HeritageLogo), findsOneWidget);
      expect(find.byKey(const Key('home_shell_indexed_stack')), findsOneWidget);
      expect(find.byKey(const Key('home_shell_navigation_bar')), findsOneWidget);

      final navBar = tester.widget<NavigationBar>(
        find.byKey(const Key('home_shell_navigation_bar')),
      );
      expect(navBar.destinations.length, 5);
      expect(find.text('Explore'), findsOneWidget);
      expect(find.text('Quiz'), findsOneWidget);
      expect(find.text('Scores'), findsOneWidget);
      expect(find.text('Progress'), findsOneWidget);
      expect(find.text('Saved'), findsOneWidget);

      // Navigate across all 5 destinations and verify header subtitles update.
      expect(find.text('Explore Heritage'), findsOneWidget);

      await tester.tap(find.text('Quiz'));
      await tester.pumpAndSettle();
      expect(find.text('Quiz Arena'), findsOneWidget);
      expect(find.text('Select Quiz Mode'), findsOneWidget);

      await tester.tap(find.text('Scores'));
      await tester.pumpAndSettle();
      expect(find.text('Scholar Scores'), findsOneWidget);
      expect(find.text('Benchmark Scholar Leaderboard'), findsOneWidget);

      await tester.tap(find.text('Progress'));
      await tester.pumpAndSettle();
      expect(find.text('Mastery & Progress'), findsOneWidget);
      expect(find.byKey(const Key('progress_summary_metrics')), findsOneWidget);

      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();
      expect(find.text('Saved Topics'), findsOneWidget);
      expect(find.text('No saved heritage topics yet'), findsOneWidget);
    });

    testWidgets(
        'preserves Explore tab input state across tab switches via IndexedStack',
        (WidgetTester tester) async {
      final state = await createSignedInState();
      await tester.pumpWidget(MindoraApp(appState: state));
      await tester.pumpAndSettle();

      // Scroll to and enter search text on Explore tab.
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
      await tester.enterText(searchFinder, 'Petra');
      await tester.pumpAndSettle();
      expect(find.text('Curated Topics (1)'), findsOneWidget);

      // Switch to Quiz, then Scores, then back to Explore.
      await tester.tap(find.text('Quiz'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Scores'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Explore'));
      await tester.pumpAndSettle();

      // TextEditingController inside Explore tab preserved 'Petra' via IndexedStack.
      final field = tester.widget<TextField>(searchFinder);
      expect(field.controller?.text, 'Petra');
      expect(find.text('Curated Topics (1)'), findsOneWidget);
    });

    testWidgets('bookmarking in Explore immediately populates Saved tab',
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
      final bookmarkFinder =
          find.byKey(const Key('bookmark_topic_topic_01_giza'));
      await tester.scrollUntilVisible(
        bookmarkFinder,
        250,
        scrollable: exploreScrollable,
      );
      await tester.ensureVisible(bookmarkFinder);
      await tester.pumpAndSettle();
      await tester.tap(bookmarkFinder);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();
      expect(find.text('Great Pyramid of Giza'), findsWidgets);
    });
  });
}
