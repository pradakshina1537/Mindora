import 'package:material_ui/material_ui.dart';

import '../models/user_progress.dart';
import '../screens/login_screen.dart';
import '../services/progress_storage_service.dart';
import 'app_state.dart';
import 'navigation.dart';
import 'theme.dart';

/// Root Material 3 application widget for Mindora powered by [AppState].
class MindoraApp extends StatefulWidget {
  const MindoraApp({
    super.key,
    required this.appState,
  });

  final AppState appState;

  static Future<MindoraApp> bootstrap() async {
    final storage = await ProgressStorageService.create();
    final state = AppState(storage: storage);
    await state.hydrate();
    return MindoraApp(appState: state);
  }

  @override
  State<MindoraApp> createState() => _MindoraAppState();
}

class _MindoraAppState extends State<MindoraApp> {
  AppState get _state => widget.appState;

  @override
  void initState() {
    super.initState();
    _state.addListener(_onStateChanged);
  }

  @override
  void didUpdateWidget(covariant MindoraApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.appState != widget.appState) {
      oldWidget.appState.removeListener(_onStateChanged);
      _state.addListener(_onStateChanged);
    }
  }

  @override
  void dispose() {
    _state.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  UserProgress _buildUserProgress() {
    final profile = _state.activeProfile;
    return UserProgress(
      playerName: profile?.displayName ?? '',
      totalXp: _state.totalXp,
      quizzesCompleted: _state.quizAttempts.length,
      currentStreak: _state.currentStreak,
      bestStreak: _state.bestStreak,
      unlockedBadgeIds: _state.unlockedBadgeIds.toList(),
    );
  }

  Future<void> _handleSettingsChanged(AppSettings settings) async {
    await _state.setThemeMode(settings.themeMode);
    await _state.setTimerDurationSeconds(settings.secondsPerQuestion);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _state.themeMode,
      home: _state.isSignedIn
          ? MainShell(
              progress: _buildUserProgress(),
              settings: _state.settings,
              onSettingsChanged: _handleSettingsChanged,
              onSwitchProfile: _state.logout,
            )
          : LoginScreen(
              profiles: _state.profiles,
              onRegister: _state.registerProfile,
              onSignIn: _state.loginWithProfile,
              onGuestSignIn: _state.loginAsGuest,
            ),
    );
  }
}
