import 'package:material_ui/material_ui.dart';

import '../models/heritage_category.dart';
import '../models/user_progress.dart';
import '../screens/explore_screen.dart';
import '../screens/home_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/stats_screen.dart';
import '../widgets/heritage_logo.dart';

/// Four-tab Material 3 navigation shell featuring [HeritageLogo.header].
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.progress,
    required this.settings,
    required this.onSettingsChanged,
    required this.onSwitchProfile,
  });

  final UserProgress progress;
  final AppSettings settings;
  final ValueChanged<AppSettings> onSettingsChanged;
  final VoidCallback onSwitchProfile;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const List<String> _tabSubtitles = <String>[
    'Heritage Quiz',
    'Heritage Atlas',
    'Your Progress',
    'Preferences',
  ];

  void _openQuiz(HeritageCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(
        progress: widget.progress,
        onSelectCategory: _openQuiz,
      ),
      const ExploreScreen(),
      StatsScreen(progress: widget.progress),
      SettingsScreen(
        settings: widget.settings,
        onSettingsChanged: widget.onSettingsChanged,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          showSubtitle: true,
          subtitle: _tabSubtitles[_selectedIndex],
        ),
        actions: <Widget>[
          IconButton(
            tooltip: 'Switch Explorer',
            icon: const Icon(Icons.logout_outlined),
            onPressed: widget.onSwitchProfile,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: pages[_selectedIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
