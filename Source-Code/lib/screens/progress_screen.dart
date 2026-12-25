import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../services/quiz_engine.dart';
import '../widgets/category_mastery_card.dart';
import '../widgets/score_trend_chart.dart';

/// Analytics dashboard combining summary metric cards, [ScoreTrendChart] for
/// the last 10 attempts, [CategoryMasteryCard] breakdown, and recent quiz history.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final delta = appState.overallImprovementDelta;
    final recent = appState.recentAttempts(limit: 10);
    final masteries = appState.topMasteredCategories;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        GridView.count(
          key: const Key('progress_summary_metrics'),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.85,
          children: <Widget>[
            _MetricCard(
              icon: Icons.bolt_outlined,
              label: 'Total XP',
              value: QuizEngine.formatTotalXp(appState.totalXp),
              subtitle: appState.rankTitle,
            ),
            _MetricCard(
              icon: Icons.local_fire_department_outlined,
              label: 'Streak',
              value: QuizEngine.formatStreak(appState.currentStreak),
              subtitle: 'Best: ${QuizEngine.formatStreak(appState.bestStreak)}',
            ),
            _MetricCard(
              icon: Icons.trending_up_outlined,
              label: 'Improvement Delta',
              value: delta.formattedAccuracyDelta,
              subtitle: delta.hasComparison
                  ? 'Latest ${delta.latestAccuracyPercent}%'
                  : 'Need 2+ runs',
            ),
            _MetricCard(
              icon: Icons.menu_book_outlined,
              label: 'Studied Topics',
              value:
                  '${appState.studiedTopics.length} / ${appState.allTopics.length}',
              subtitle: '${appState.quizAttempts.length} quizzes taken',
            ),
          ],
        ),
        const SizedBox(height: 14),
        ScoreTrendChart(attempts: recent),
        const SizedBox(height: 18),
        Text(
          'Category Mastery',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        ...masteries.map(
          (mastery) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CategoryMasteryCard(mastery: mastery),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Recent Quiz History (${recent.length})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        if (recent.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('No quiz attempts recorded yet.'),
            ),
          )
        else
          ...recent.map(
            (attempt) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                key: Key('history_attempt_${attempt.id}'),
                child: ListTile(
                  leading: Icon(attempt.mode.icon, color: colors.primary),
                  title: Text(
                    '${attempt.mode.label} • ${QuizEngine.formatScore(attempt.correctCount, attempt.totalQuestions)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    'Category: ${attempt.categoryId} • ${QuizEngine.formatDuration(attempt.duration)}',
                  ),
                  trailing: Text(
                    QuizEngine.formatEarnedXp(attempt.xpEarned),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
  });

  final IconData icon;
  final String label;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(icon, size: 16, color: colors.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
