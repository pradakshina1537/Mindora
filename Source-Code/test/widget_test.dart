import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app.dart';
import 'package:mindora/app/app_state.dart';
import 'package:mindora/app/theme.dart';
import 'package:mindora/models/user_progress.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/services/storage_service.dart';
import 'package:mindora/widgets/heritage_logo.dart';

void main() {
  group('HeritageLogo widget', () {
    testWidgets('renders hero, header, and iconOnly variants without overflow',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            appBar: AppBar(
              title: const HeritageLogo.header(showSubtitle: true),
            ),
            body: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  HeritageLogo.hero(),
                  SizedBox(height: 16),
                  HeritageLogo.icon(),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.byType(HeritageLogo), findsNWidgets(3));
      expect(find.text('Mindora'), findsNWidgets(2));
      expect(find.text('Heritage Quiz'), findsOneWidget);
      expect(find.text('World & Cultural Heritage Quiz'), findsOneWidget);
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets('renders cleanly under dark theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: const Scaffold(
            body: Center(
              child: HeritageLogo.hero(
                title: 'Mindora Dark',
                subtitle: 'Heritage Branding',
              ),
            ),
          ),
        ),
      );

      expect(find.text('Mindora Dark'), findsOneWidget);
      expect(find.text('Heritage Branding'), findsOneWidget);
    });
  });

  group('Mindora app branding & persistence flow', () {
    testWidgets('shows HeritageLogo on login screen and transitions to app header',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final progressStorage = await ProgressStorageService.create();
      final appState = AppState(storage: progressStorage);
      await appState.hydrate();

      await tester.pumpWidget(MindoraApp(appState: appState));

      // Login screen shows hero HeritageLogo.
      expect(find.text('Mindora'), findsOneWidget);
      expect(find.text('Start Heritage Quiz'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('create_name_field')),
        'Aarav',
      );
      final submitFinder = find.byKey(const Key('create_submit_button'));
      await tester.ensureVisible(submitFinder);
      await tester.pumpAndSettle();
      await tester.tap(submitFinder);
      await tester.pumpAndSettle();

      // HomeShell header shows HeritageLogo.header and 5 navigation tabs.
      expect(find.text('Welcome, Aarav'), findsOneWidget);
      expect(find.byType(HeritageLogo), findsOneWidget);
      expect(find.byType(IndexedStack), findsOneWidget);
      expect(find.text('Explore'), findsOneWidget);
      expect(find.text('Quiz'), findsOneWidget);
      expect(find.text('Scores'), findsOneWidget);
      expect(find.text('Progress'), findsOneWidget);
      expect(find.text('Saved'), findsOneWidget);

      // Verify profile was persisted via ProgressStorageService.
      expect(progressStorage.loadActiveProfile()?.displayName, 'Aarav');
    });

    test('StorageService saves and loads settings and progress', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final storage = await StorageService.create();

      const progress = UserProgress(
        playerName: 'Maya',
        totalXp: 120,
        currentStreak: 3,
      );
      const settings = AppSettings(
        themeMode: ThemeMode.dark,
        questionsPerQuiz: 15,
      );

      await storage.saveProgress(progress);
      await storage.saveSettings(settings);

      final loadedProgress = storage.loadProgress();
      final loadedSettings = storage.loadSettings();

      expect(loadedProgress.playerName, 'Maya');
      expect(loadedProgress.totalXp, 120);
      expect(loadedProgress.currentStreak, 3);
      expect(loadedSettings.themeMode, ThemeMode.dark);
      expect(loadedSettings.questionsPerQuiz, 15);
    });
  });
}
