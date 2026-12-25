import 'package:material_ui/material_ui.dart';

import '../screens/login_screen.dart';
import '../services/progress_storage_service.dart';
import 'app_state.dart';
import 'home_shell.dart';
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

/// Convenience alias matching prompt naming.
typedef HeritageQuizApp = MindoraApp;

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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _state.themeMode,
      home: _state.isSignedIn
          ? HomeShell(appState: _state)
          : LoginScreen(
              profiles: _state.profiles,
              onRegister: _state.registerProfile,
              onSignIn: _state.loginWithProfile,
              onGuestSignIn: _state.loginAsGuest,
            ),
    );
  }
}
