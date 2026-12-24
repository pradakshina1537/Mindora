import 'package:material_ui/material_ui.dart';

import '../models/heritage_badge.dart';
import '../services/quiz_engine.dart';
import '../widgets/badge_chip.dart';
import '../widgets/heritage_logo.dart';

/// Quiz result summary screen displaying score, accuracy, XP earned, duration,
/// and newly unlocked badges.
class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.score,
    required this.total,
    this.evaluation,
    this.newlyUnlockedBadges = const <HeritageBadge>[],
  });

  final int score;
  final int total;
  final QuizEvaluation? evaluation;
  final List<HeritageBadge> newlyUnlockedBadges;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final eval = evaluation;

    return Scaffold(
      appBar: AppBar(
        title: const HeritageLogo.header(
          size: 30,
          title: 'Mindora',
          subtitle: 'Quiz Results',
          showSubtitle: true,
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: <Widget>[
              Card(
                color: colors.primaryContainer.withValues(alpha: 0.55),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: <Widget>[
                      Icon(
                        Icons.emoji_events_outlined,
                        size: 48,
                        color: colors.primary,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        QuizEngine.formatScore(score, total),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (eval != null) ...<Widget>[
                        const SizedBox(height: 8),
                        Text(
                          '${eval.formattedXp} • ${eval.formattedDuration} • Max Streak ${eval.maxAnswerStreak}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (newlyUnlockedBadges.isNotEmpty) ...<Widget>[
                const SizedBox(height: 16),
                Text(
                  'Newly Unlocked Badges',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: newlyUnlockedBadges
                      .map(
                        (badge) => BadgeChip(
                          title: badge.title,
                          unlocked: true,
                        ),
                      )
                      .toList(),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.check),
                label: const Text('Done'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
