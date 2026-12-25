import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../services/quiz_engine.dart';

/// Scoreboard view displaying the learner XP rank progress card, sortable offline
/// leaderboard (XP, Accuracy, Quizzes), Top Runs history, and Badges grid.
class ScoreboardScreen extends StatefulWidget {
  const ScoreboardScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<ScoreboardScreen> createState() => _ScoreboardScreenState();
}

class _ScoreboardScreenState extends State<ScoreboardScreen> {
  LeaderboardSortMode _sortMode = LeaderboardSortMode.highestXp;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final state = widget.appState;
    final entries = state.getBenchmarkScholarLeaderboard(sortBy: _sortMode);
    final rank = state.activeLearnerLeaderboardRank(sortBy: _sortMode);
    final topRuns = state.scoreboard.take(5).toList(growable: false);
    final badges = state.badges;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        // Learner XP Rank Progress Card
        Card(
          key: const Key('scoreboard_rank_card'),
          color: colors.primaryContainer.withValues(alpha: 0.65),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Icon(Icons.workspace_premium, color: colors.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        state.rankTitle,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (rank != null)
                      Chip(
                        label: Text('Rank #$rank'),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: state.rankProgress),
                const SizedBox(height: 8),
                Text(
                  state.nextRankTitle == null
                      ? '${QuizEngine.formatTotalXp(state.totalXp)} • Highest Heritage Rank Reached'
                      : '${QuizEngine.formatTotalXp(state.totalXp)} • ${state.xpToNextRank} XP to ${state.nextRankTitle}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Benchmark Scholar Leaderboard',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        SegmentedButton<LeaderboardSortMode>(
          key: const Key('scoreboard_sort_selector'),
          segments: const <ButtonSegment<LeaderboardSortMode>>[
            ButtonSegment<LeaderboardSortMode>(
              value: LeaderboardSortMode.highestXp,
              label: Text('XP'),
            ),
            ButtonSegment<LeaderboardSortMode>(
              value: LeaderboardSortMode.highestAccuracy,
              label: Text('Accuracy'),
            ),
            ButtonSegment<LeaderboardSortMode>(
              value: LeaderboardSortMode.mostQuizzes,
              label: Text('Quizzes'),
            ),
          ],
          selected: <LeaderboardSortMode>{_sortMode},
          onSelectionChanged: (selection) {
            setState(() => _sortMode = selection.first);
          },
        ),
        const SizedBox(height: 12),
        ...entries.asMap().entries.map((item) {
          final index = item.key;
          final entry = item.value;
          final isActiveUser = entry.learnerId == state.activeUserId;
          final quizzesCount = state.quizzesCountForLearner(entry.learnerId);

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              key: Key('leaderboard_row_${entry.id}'),
              color: isActiveUser
                  ? colors.primaryContainer.withValues(alpha: 0.45)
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
                  '${entry.accuracyPercent}% accuracy • $quizzesCount quizzes • ${QuizEngine.formatSeconds(entry.durationSeconds)}',
                ),
                trailing: Text(
                  QuizEngine.formatEarnedXp(entry.xpEarned),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 18),
        Text(
          'Top Runs History',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        if (topRuns.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Complete a quiz to record your Top Runs history.'),
            ),
          )
        else
          ...topRuns.map(
            (run) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: Icon(run.mode.icon, color: colors.primary),
                  title: Text(
                    '${run.mode.label} • ${QuizEngine.formatScore(run.score, run.totalQuestions)}',
                  ),
                  subtitle: Text(
                    '${run.displayName} • ${QuizEngine.formatSeconds(run.durationSeconds)}',
                  ),
                  trailing: Text(
                    QuizEngine.formatEarnedXp(run.xpEarned),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(height: 18),
        Text(
          'Heritage Badges (${state.unlockedBadges.length}/${badges.length})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        GridView.builder(
          key: const Key('scoreboard_badges_grid'),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: badges.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.55,
          ),
          itemBuilder: (context, index) {
            final badge = badges[index];
            return Card(
              key: Key('badge_grid_card_${badge.id}'),
              color: badge.isUnlocked
                  ? colors.secondaryContainer.withValues(alpha: 0.55)
                  : colors.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Icon(
                          badge.isUnlocked
                              ? badge.icon
                              : Icons.lock_outline,
                          size: 20,
                          color: badge.isUnlocked
                              ? colors.primary
                              : colors.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            badge.tier.label,
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: badge.isUnlocked
                                  ? colors.primary
                                  : colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      badge.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      badge.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
