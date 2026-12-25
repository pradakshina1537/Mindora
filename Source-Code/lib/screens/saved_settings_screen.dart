import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../data/heritage_topics_data.dart';
import '../models/quiz_attempt.dart';
import '../services/quiz_engine.dart';
import '../widgets/topic_card.dart';
import 'flashcard_screen.dart';
import 'quiz_runner_screen.dart';
import 'topic_detail_screen.dart';

/// Saved topics and settings screen with active profile summary, bookmarked
/// topics, Mistake Bank review launcher, Flashcards access, ThemeMode switcher,
/// timer duration selector, switch-profile/sign-out, and reset confirmation.
class SavedSettingsScreen extends StatelessWidget {
  const SavedSettingsScreen({
    super.key,
    required this.appState,
    this.onBrowseExplore,
  });

  final AppState appState;
  final VoidCallback? onBrowseExplore;

  static const List<int> _timerOptions = <int>[15, 20, 30, 45];

  void _launchMistakeReview(BuildContext context) {
    final mistakeQuestions = appState.buildQuizSession(
      mode: QuizMode.mistakesReview,
      limit: 30,
    );
    if (mistakeQuestions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your Mistake Bank is currently empty!'),
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizRunnerScreen(
          appState: appState,
          title: 'Mistake Bank Review',
          mode: QuizMode.mistakesReview,
          questions: mistakeQuestions,
        ),
      ),
    );
  }

  void _launchFlashcards(BuildContext context) {
    final savedTopics = appState.allTopics
        .where((t) => appState.bookmarks.contains(t.id))
        .toList(growable: false);
    final facts = savedTopics.isNotEmpty
        ? savedTopics.expand((t) => t.facts).toList(growable: false)
        : heritageLearningFactsData;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FlashcardScreen(
          title: savedTopics.isNotEmpty
              ? 'Bookmarked Flashcards'
              : 'Heritage Flashcards',
          facts: facts,
          appState: appState,
        ),
      ),
    );
  }

  Future<void> _confirmResetProgress(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        key: const Key('reset_progress_dialog'),
        title: const Text('Reset Learning Progress?'),
        content: const Text(
          'This clears XP, streaks, quiz history, mistakes, bookmarks, and badges for the active explorer profile.',
        ),
        actions: <Widget>[
          TextButton(
            key: const Key('reset_cancel_button'),
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('reset_confirm_button'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset Progress'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await appState.resetActiveProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final profile = appState.activeProfile;
    final savedTopics = appState.allTopics
        .where((t) => appState.bookmarks.contains(t.id))
        .toList(growable: false);
    final mistakeCount = appState.mistakeBankIds.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        // Active profile summary card
        Card(
          key: const Key('saved_profile_summary_card'),
          color: colors.primaryContainer.withValues(alpha: 0.55),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: <Widget>[
                CircleAvatar(
                  radius: 24,
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  child: Icon(
                    profile?.avatar.icon ?? Icons.person_outline,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        profile?.displayName ?? 'Heritage Explorer',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '${appState.rankTitle} • ${QuizEngine.formatTotalXp(appState.totalXp)} • ${profile?.isGuest == true ? 'Guest' : (profile?.hasPin == true ? 'PIN Protected' : 'Local Profile')}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  key: const Key('saved_switch_profile_button'),
                  onPressed: appState.logout,
                  icon: const Icon(Icons.logout_outlined, size: 18),
                  label: const Text('Switch'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Mistake Bank & Flashcards study shortcuts
        Row(
          children: <Widget>[
            Expanded(
              child: FilledButton.tonalIcon(
                key: const Key('saved_mistake_bank_button'),
                onPressed: mistakeCount == 0
                    ? null
                    : () => _launchMistakeReview(context),
                icon: const Icon(Icons.replay_circle_filled_outlined),
                label: Text('Mistake Bank ($mistakeCount)'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.tonalIcon(
                key: const Key('saved_flashcards_button'),
                onPressed: () => _launchFlashcards(context),
                icon: const Icon(Icons.style_outlined),
                label: const Text('Flashcards'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          'Bookmarked Topics (${savedTopics.length})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        if (savedTopics.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: <Widget>[
                  Text(
                    'No saved heritage topics yet',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Bookmark topics from Explore to revisit their historical facts anytime.',
                    textAlign: TextAlign.center,
                  ),
                  if (onBrowseExplore != null) ...<Widget>[
                    const SizedBox(height: 10),
                    FilledButton.tonal(
                      onPressed: onBrowseExplore,
                      child: const Text('Browse Explore'),
                    ),
                  ],
                ],
              ),
            ),
          )
        else
          ...savedTopics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TopicCard(
                topic: topic,
                isBookmarked: true,
                isStudied: appState.studiedTopics.contains(topic.id),
                onBookmarkToggle: () => appState.toggleBookmark(topic.id),
                onMarkStudied: () => appState.markTopicStudied(topic.id),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TopicDetailScreen(
                        topic: topic,
                        appState: appState,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        const SizedBox(height: 18),
        Text(
          'App Preferences',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Theme Mode',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                SegmentedButton<ThemeMode>(
                  key: const Key('saved_theme_selector'),
                  segments: const <ButtonSegment<ThemeMode>>[
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.system,
                      label: Text('System'),
                    ),
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.light,
                      label: Text('Light'),
                    ),
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.dark,
                      label: Text('Dark'),
                    ),
                  ],
                  selected: <ThemeMode>{appState.themeMode},
                  onSelectionChanged: (selection) {
                    appState.setThemeMode(selection.first);
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Timed Quiz Seconds Per Question',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: _timerOptions
                      .map(
                        (seconds) => ChoiceChip(
                          key: Key('timer_option_$seconds'),
                          label: Text('${seconds}s'),
                          selected: appState.timerDurationSeconds == seconds,
                          onSelected: (_) =>
                              appState.setTimerDurationSeconds(seconds),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          key: const Key('saved_reset_progress_button'),
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.error,
          ),
          onPressed: () => _confirmResetProgress(context),
          icon: const Icon(Icons.delete_outline),
          label: const Text('Reset Progress'),
        ),
      ],
    );
  }
}
