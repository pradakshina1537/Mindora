import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app/app.dart';
import 'package:mindora/app/app_state.dart';
import 'package:mindora/models/learner_profile.dart';
import 'package:mindora/services/progress_storage_service.dart';

void main() {
  Future<AppState> createHydratedState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    return state;
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  group('LoginScreen UI & interactions', () {
    testWidgets(
        'renders HeritageLogo, toggle, 6 avatar options, and validates optional 4-digit PIN',
        (WidgetTester tester) async {
      final state = await createHydratedState();
      await tester.pumpWidget(MindoraApp(appState: state));

      expect(find.text('Mindora'), findsOneWidget);
      expect(find.byKey(const Key('login_mode_toggle')), findsOneWidget);

      // All 6 LearnerAvatar options appear in Create Account mode.
      for (final avatar in LearnerAvatar.options) {
        expect(
          find.byKey(Key('avatar_option_${avatar.id}')),
          findsOneWidget,
        );
      }

      // Select an avatar and test invalid PIN validation.
      await tapVisible(tester, find.byKey(const Key('avatar_option_scholar')));
      await tester.enterText(
        find.byKey(const Key('create_name_field')),
        'Meera',
      );
      await tester.enterText(
        find.byKey(const Key('create_pin_field')),
        '12',
      );
      await tapVisible(tester, find.byKey(const Key('create_submit_button')));

      expect(
        find.text('Enter exactly 4 numeric digits or leave blank'),
        findsOneWidget,
      );
      expect(state.isSignedIn, isFalse);

      // Enter valid 4-digit PIN and register.
      await tester.enterText(
        find.byKey(const Key('create_pin_field')),
        '4820',
      );
      await tapVisible(tester, find.byKey(const Key('create_submit_button')));

      expect(state.isSignedIn, isTrue);
      expect(state.activeProfile?.displayName, 'Meera');
      expect(state.activeProfile?.avatar, LearnerAvatar.scholar);
      expect(state.activeProfile?.pin, '4820');
    });

    testWidgets(
        'quick-switch cards support instant sign-in and PIN-protected sign-in',
        (WidgetTester tester) async {
      final state = await createHydratedState();
      final pNoPin = await state.registerProfile(
        displayName: 'Rohan',
        avatar: LearnerAvatar.navigator,
      );
      final pWithPin = await state.registerProfile(
        displayName: 'Ananya',
        avatar: LearnerAvatar.artisan,
        pin: '1357',
      );
      await state.logout();

      await tester.pumpWidget(MindoraApp(appState: state));
      await tester.pumpAndSettle();

      // Saved profiles exist, so Sign In quick-switch cards are displayed.
      expect(
        find.byKey(Key('quick_switch_card_${pNoPin.profile!.id}')),
        findsOneWidget,
      );
      expect(
        find.byKey(Key('quick_switch_card_${pWithPin.profile!.id}')),
        findsOneWidget,
      );

      // Tap PIN-protected profile -> prompts for 4-digit PIN.
      await tapVisible(
        tester,
        find.byKey(Key('quick_switch_card_${pWithPin.profile!.id}')),
      );
      expect(find.byKey(const Key('verify_pin_field')), findsOneWidget);

      // Wrong PIN shows error.
      await tester.enterText(
        find.byKey(const Key('verify_pin_field')),
        '9999',
      );
      await tapVisible(tester, find.byKey(const Key('verify_pin_submit_button')));
      expect(find.text('Incorrect 4-digit PIN.'), findsOneWidget);
      expect(state.isSignedIn, isFalse);

      // Right PIN unlocks and signs in.
      await tester.enterText(
        find.byKey(const Key('verify_pin_field')),
        '1357',
      );
      await tapVisible(tester, find.byKey(const Key('verify_pin_submit_button')));
      expect(state.isSignedIn, isTrue);
      expect(state.activeProfile?.displayName, 'Ananya');

      // Logout and quick-switch to PIN-free profile in one tap.
      await state.logout();
      await tester.pumpAndSettle();

      await tapVisible(
        tester,
        find.byKey(Key('quick_switch_card_${pNoPin.profile!.id}')),
      );
      expect(state.isSignedIn, isTrue);
      expect(state.activeProfile?.displayName, 'Rohan');
    });

    testWidgets('supports toggling between Sign In and Create Account plus Guest',
        (WidgetTester tester) async {
      final state = await createHydratedState();
      await state.registerProfile(displayName: 'Kavya');
      await state.logout();

      await tester.pumpWidget(MindoraApp(appState: state));
      await tester.pumpAndSettle();

      // Switch to Create Account tab.
      await tester.tap(find.text('Create Account'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('create_name_field')), findsOneWidget);

      // Switch back to Sign In tab and use Guest button.
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Quick Switch Saved Profiles'), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('guest_signin_button')));
      expect(state.isSignedIn, isTrue);
      expect(state.activeProfile?.isGuest, isTrue);
    });
  });
}
