import 'package:material_ui/material_ui.dart';

import '../screens/explore_screen.dart';
import '../screens/progress_screen.dart';
import '../screens/quiz_setup_screen.dart';
import '../screens/saved_settings_screen.dart';
import '../screens/scoreboard_screen.dart';
import '../screens/settings_screen.dart';
import '../widgets/heritage_logo.dart';
import 'app_state.dart';

/// Five-destination Material 3 navigation shell (`Explore`, `Quiz`, `Scores`,
/// `Progress`, `Saved`) preserving tab state with [IndexedStack].
class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.appState,
    this.initialIndex = 0,
  });

  final AppState appState;
  final int initialIndex;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late int _selectedIndex;

  static const List<String> _tabSubtitles = <String>[
    'Explore Heritage',
    'Quiz Arena',
    'Scholar Scores',
    'Mastery & Progress',
    'Saved Topics',
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex.clamp(0, 4);
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: const HeritageLogo.header(
              size: 30,
              title: 'Mindora',
              subtitle: 'Preferences',
              showSubtitle: true,
            ),
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: SettingsScreen(
                settings: widget.appState.settings,
                onSettingsChanged: (settings) async {
                  await widget.appState.setThemeMode(settings.themeMode);
                  await widget.appState
                      .setTimerDurationSeconds(settings.secondsPerQuestion);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profile = widget.appState.activeProfile;

    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          showSubtitle: true,
          subtitle: _tabSubtitles[_selectedIndex],
        ),
        actions: <Widget>[
          if (profile != null)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Chip(
                avatar: Icon(profile.avatar.icon, size: 16),
                label: Text(
                  profile.displayName,
                  style: theme.textTheme.labelMedium,
                ),
                visualDensity: VisualDensity.compact,
              ),
            ),
          IconButton(
            key: const Key('shell_settings_button'),
            tooltip: 'Settings',
            icon: const Icon(Icons.tune_outlined),
            onPressed: _openSettings,
          ),
          IconButton(
            key: const Key('shell_logout_button'),
            tooltip: 'Switch Explorer',
            icon: const Icon(Icons.logout_outlined),
            onPressed: widget.appState.logout,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: IndexedStack(
            key: const Key('home_shell_indexed_stack'),
            index: _selectedIndex,
            children: <Widget>[
              ExploreScreen(
                key: const PageStorageKey<String>('tab_explore'),
                appState: widget.appState,
                onOpenSaved: () => setState(() => _selectedIndex = 4),
              ),
              QuizSetupScreen(
                key: const PageStorageKey<String>('tab_quiz'),
                appState: widget.appState,
              ),
              ScoreboardScreen(
                key: const PageStorageKey<String>('tab_scores'),
                appState: widget.appState,
              ),
              ProgressScreen(
                key: const PageStorageKey<String>('tab_progress'),
                appState: widget.appState,
              ),
              SavedSettingsScreen(
                key: const PageStorageKey<String>('tab_saved'),
                appState: widget.appState,
                onBrowseExplore: () => setState(() => _selectedIndex = 0),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        key: const Key('home_shell_navigation_bar'),
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.leaderboard_outlined),
            selectedIcon: Icon(Icons.leaderboard),
            label: 'Scores',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmarks_outlined),
            selectedIcon: Icon(Icons.bookmarks),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}
