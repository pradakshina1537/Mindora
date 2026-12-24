import 'package:material_ui/material_ui.dart';

import '../models/heritage_category.dart';
import '../models/heritage_topic.dart';
import '../models/quiz_attempt.dart';
import '../models/quiz_question.dart';
import '../screens/quiz_screen.dart';
import '../screens/settings_screen.dart';
import '../services/quiz_engine.dart';
import '../widgets/badge_chip.dart';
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
              _ExploreTab(
                key: const PageStorageKey<String>('tab_explore'),
                appState: widget.appState,
              ),
              _QuizTab(
                key: const PageStorageKey<String>('tab_quiz'),
                appState: widget.appState,
              ),
              _ScoresTab(
                key: const PageStorageKey<String>('tab_scores'),
                appState: widget.appState,
              ),
              _ProgressTab(
                key: const PageStorageKey<String>('tab_progress'),
                appState: widget.appState,
              ),
              _SavedTab(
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

class _ExploreTab extends StatefulWidget {
  const _ExploreTab({super.key, required this.appState});

  final AppState appState;

  @override
  State<_ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<_ExploreTab> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final state = widget.appState;
    final spotlight = state.dailyTopicSpotlight;
    final topics = state.filteredTopics;
    final playerName = state.activeProfile?.displayName ?? 'Heritage Explorer';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Welcome, $playerName',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${state.rankTitle} • ${QuizEngine.formatTotalXp(state.totalXp)} • ${QuizEngine.formatStreak(state.currentStreak)}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                  ),
                ),
                if (spotlight != null) ...<Widget>[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.surface.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Daily Spotlight • ${spotlight.era}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          spotlight.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          spotlight.summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          key: const Key('explore_search_field'),
          controller: _searchController,
          onChanged: state.setTopicSearchQuery,
          decoration: InputDecoration(
            labelText: 'Search heritage topics, regions, or tags',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      state.setTopicSearchQuery('');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: const Text('All'),
                  selected: state.selectedCategoryId == 'all',
                  onSelected: (_) => state.setCategoryFilter('all'),
                ),
              ),
              ...state.categories.map(
                (category) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category.title),
                    selected: state.selectedCategoryId == category.id,
                    onSelected: (_) => state.setCategoryFilter(category.id),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Curated Topics (${topics.length})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        if (topics.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('No heritage topics match your current filter.'),
            ),
          )
        else
          ...topics.map((topic) => _TopicTile(topic: topic, appState: state)),
      ],
    );
  }
}

class _TopicTile extends StatelessWidget {
  const _TopicTile({
    required this.topic,
    required this.appState,
  });

  final HeritageTopic topic;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final isSaved = appState.bookmarks.contains(topic.id);
    final isStudied = appState.studiedTopics.contains(topic.id);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          title: Text(
            topic.title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text('${topic.region} • ${topic.era}\n${topic.summary}'),
          isThreeLine: true,
          trailing: Wrap(
            spacing: 4,
            children: <Widget>[
              IconButton(
                tooltip: isStudied ? 'Studied' : 'Mark Studied',
                icon: Icon(
                  isStudied
                      ? Icons.check_circle
                      : Icons.check_circle_outline,
                  color: isStudied
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
                onPressed: () => appState.markTopicStudied(topic.id),
              ),
              IconButton(
                key: Key('bookmark_topic_${topic.id}'),
                tooltip: isSaved ? 'Remove Bookmark' : 'Save Topic',
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                ),
                onPressed: () => appState.toggleBookmark(topic.id),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizTab extends StatefulWidget {
  const _QuizTab({super.key, required this.appState});

  final AppState appState;

  @override
  State<_QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<_QuizTab> {
  QuizMode _selectedMode = QuizMode.practice;
  QuizDifficulty? _selectedDifficulty;
  HeritageCategory _selectedCategory = HeritageCategory.indianHeritage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mistakeCount = widget.appState.mistakeBankIds.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          'Select Quiz Mode',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        SegmentedButton<QuizMode>(
          key: const Key('quiz_mode_selector'),
          segments: QuizMode.values
              .map(
                (m) => ButtonSegment<QuizMode>(
                  value: m,
                  icon: Icon(m.icon),
                  label: Text(m.label),
                ),
              )
              .toList(),
          selected: <QuizMode>{_selectedMode},
          onSelectionChanged: (selection) {
            setState(() => _selectedMode = selection.first);
          },
        ),
        const SizedBox(height: 8),
        Text(
          _selectedMode == QuizMode.mistakesReview
              ? '${_selectedMode.description} ($mistakeCount saved)'
              : _selectedMode.description,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Difficulty',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: <Widget>[
            ChoiceChip(
              label: const Text('Mixed'),
              selected: _selectedDifficulty == null,
              onSelected: (_) => setState(() => _selectedDifficulty = null),
            ),
            ...QuizDifficulty.values.map(
              (diff) => ChoiceChip(
                label: Text(diff.label),
                selected: _selectedDifficulty == diff,
                onSelected: (_) => setState(() => _selectedDifficulty = diff),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Category',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        ...widget.appState.categories.map((category) {
          final isSelected = _selectedCategory.id == category.id;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              color: isSelected
                  ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5)
                  : null,
              child: ListTile(
                leading: Icon(category.icon),
                title: Text(category.title),
                subtitle: Text(category.region),
                trailing: isSelected
                    ? Icon(Icons.check_circle, color: theme.colorScheme.primary)
                    : null,
                onTap: () => setState(() => _selectedCategory = category),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        FilledButton.icon(
          key: const Key('launch_quiz_button'),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => QuizScreen(category: _selectedCategory),
              ),
            );
          },
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text('Start ${_selectedMode.label}'),
        ),
      ],
    );
  }
}

class _ScoresTab extends StatefulWidget {
  const _ScoresTab({super.key, required this.appState});

  final AppState appState;

  @override
  State<_ScoresTab> createState() => _ScoresTabState();
}

class _ScoresTabState extends State<_ScoresTab> {
  LeaderboardSortMode _sortMode = LeaderboardSortMode.highestXp;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entries = widget.appState.getBenchmarkScholarLeaderboard(
      sortBy: _sortMode,
    );
    final rank = widget.appState.activeLearnerLeaderboardRank(sortBy: _sortMode);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Benchmark Scholar Leaderboard',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (rank != null) Chip(label: Text('Your Rank #$rank')),
          ],
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SegmentedButton<LeaderboardSortMode>(
            key: const Key('scores_sort_selector'),
            segments: const <ButtonSegment<LeaderboardSortMode>>[
              ButtonSegment<LeaderboardSortMode>(
                value: LeaderboardSortMode.highestXp,
                label: Text('Top XP'),
              ),
              ButtonSegment<LeaderboardSortMode>(
                value: LeaderboardSortMode.highestAccuracy,
                label: Text('Accuracy'),
              ),
              ButtonSegment<LeaderboardSortMode>(
                value: LeaderboardSortMode.fastestTime,
                label: Text('Fastest'),
              ),
              ButtonSegment<LeaderboardSortMode>(
                value: LeaderboardSortMode.mostRecent,
                label: Text('Recent'),
              ),
            ],
            selected: <LeaderboardSortMode>{_sortMode},
            onSelectionChanged: (selection) {
              setState(() => _sortMode = selection.first);
            },
          ),
        ),
        const SizedBox(height: 12),
        ...entries.asMap().entries.map((item) {
          final index = item.key;
          final entry = item.value;
          final isActiveUser =
              entry.learnerId == widget.appState.activeUserId;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              color: isActiveUser
                  ? theme.colorScheme.primaryContainer.withValues(alpha: 0.45)
                  : null,
              child: ListTile(
                leading: CircleAvatar(
                  child: Text('#${index + 1}'),
                ),
                title: Text(
                  entry.displayName,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${entry.mode.label} • ${QuizEngine.formatScore(entry.score, entry.totalQuestions)} • ${QuizEngine.formatSeconds(entry.durationSeconds)}',
                ),
                trailing: Text(
                  QuizEngine.formatEarnedXp(entry.xpEarned),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _ProgressTab extends StatelessWidget {
  const _ProgressTab({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final delta = appState.overallImprovementDelta;
    final masteries = appState.topMasteredCategories;
    final badges = appState.badges;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  appState.rankTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(value: appState.rankProgress),
                const SizedBox(height: 8),
                Text(
                  appState.nextRankTitle == null
                      ? '${QuizEngine.formatTotalXp(appState.totalXp)} • Max Rank Reached'
                      : '${QuizEngine.formatTotalXp(appState.totalXp)} • ${appState.xpToNextRank} XP to ${appState.nextRankTitle}',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: <Widget>[
                    Chip(
                      label: Text(
                        'Streak: ${QuizEngine.formatStreak(appState.currentStreak)}',
                      ),
                    ),
                    Chip(
                      label: Text(
                        'Delta: ${delta.formattedAccuracyDelta}',
                      ),
                    ),
                    Chip(
                      label: Text('Attempts: ${appState.quizAttempts.length}'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Badges (${appState.unlockedBadges.length}/${badges.length})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: badges
              .map(
                (badge) => BadgeChip(
                  title: badge.title,
                  unlocked: badge.isUnlocked,
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        Text(
          'Category Mastery',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        ...masteries.map(
          (m) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            m.category.title,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Text('${m.masteryPercent}% • ${m.masteryLabel}'),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(value: m.masteryPercent / 100),
                    const SizedBox(height: 4),
                    Text(
                      'Studied ${m.studiedTopics}/${m.totalTopics} topics • Best quiz ${m.bestAccuracyPercent}%',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SavedTab extends StatelessWidget {
  const _SavedTab({
    super.key,
    required this.appState,
    required this.onBrowseExplore,
  });

  final AppState appState;
  final VoidCallback onBrowseExplore;

  @override
  Widget build(BuildContext context) {
    final savedTopics = appState.allTopics
        .where((topic) => appState.bookmarks.contains(topic.id))
        .toList(growable: false);

    if (savedTopics.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.bookmarks_outlined,
                    size: 40,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No saved heritage topics yet',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Bookmark topics from Explore to revisit their historical facts anytime.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 14),
                  FilledButton.tonal(
                    onPressed: onBrowseExplore,
                    child: const Text('Browse Explore'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: savedTopics.length,
      itemBuilder: (context, index) => _TopicTile(
        topic: savedTopics[index],
        appState: appState,
      ),
    );
  }
}
