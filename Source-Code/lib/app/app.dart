import 'package:material_ui/material_ui.dart';

import '../models/user_progress.dart';
import '../screens/login_screen.dart';
import '../services/storage_service.dart';
import 'navigation.dart';
import 'theme.dart';

/// Root Material 3 application widget for Mindora.
class MindoraApp extends StatefulWidget {
  const MindoraApp({
    super.key,
    this.storageService,
  });

  final StorageService? storageService;

  @override
  State<MindoraApp> createState() => _MindoraAppState();
}

class _MindoraAppState extends State<MindoraApp> {
  late UserProgress _progress;
  late AppSettings _settings;
  late bool _signedIn;

  @override
  void initState() {
    super.initState();
    _progress = widget.storageService?.loadProgress() ?? const UserProgress();
    _settings = widget.storageService?.loadSettings() ?? const AppSettings();
    _signedIn = _progress.hasProfile;
  }

  Future<void> _handleSignIn(String name) async {
    final updated = _progress.copyWith(playerName: name);
    setState(() {
      _progress = updated;
      _signedIn = true;
    });
    await widget.storageService?.saveProgress(updated);
  }

  Future<void> _handleSettingsChanged(AppSettings settings) async {
    setState(() => _settings = settings);
    await widget.storageService?.saveSettings(settings);
  }

  void _handleSwitchProfile() {
    setState(() => _signedIn = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _settings.themeMode,
      home: _signedIn
          ? MainShell(
              progress: _progress,
              settings: _settings,
              onSettingsChanged: _handleSettingsChanged,
              onSwitchProfile: _handleSwitchProfile,
            )
          : LoginScreen(
              initialName: _progress.playerName,
              onContinue: _handleSignIn,
            ),
    );
  }
}
