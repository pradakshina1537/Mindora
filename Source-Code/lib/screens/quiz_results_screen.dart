import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../models/heritage_badge.dart';
import '../models/quiz_attempt.dart';
import '../models/quiz_question.dart';
import '../services/quiz_engine.dart';
import '../widgets/badge_chip.dart';
import '../widgets/heritage_logo.dart';
import 'quiz_runner_screen.dart';

/// Detailed post-quiz summary displaying final score, accuracy percentage, XP
/// earned, duration, previous-best comparison, expandable answer review, and
/// a "Retry Missed Questions" action.
class QuizResultsScreen extends StatelessWidget {
  const QuizResultsScreen({
    super.key,
    required this.score,
    required this.total,
    this.appState,
    this.questions = const <QuizQuestion>[],
    this.evaluation,
    this.newlyUnlockedBadges = const <HeritageBadge>[],
    this.previousBestAccuracyPercent,
  });

  final int score;
  final int total;
  final AppState? appState;
  final List<QuizQuestion> questions;
  final QuizEvaluation? evaluation;
  final List<HeritageBadge> newlyUnlockedBadges;
  final int? previousBestAccuracyPercent;

  int get _accuracyPercent =>
      evaluation?.accuracyPercent ??
      (total <= 0 ? 0 : ((score / total) * 100).round());

  List<QuizQuestion> _missedQuestions() {
    final eval = evaluation;
    if (eval == null || questions.isEmpty) return const <QuizQuestion>[];
    final missedIds = eval.attempt.missedQuestionIds.toSet();
    return questions
        .where((q) => missedIds.contains(q.id))
        .toList(growable: false);
  }

  String _previousBestSummary() {
    final prev = previousBestAccuracyPercent;
    if (prev == null) {
      return 'First recorded benchmark for this scope';
    }
    final delta = _accuracyPercent - prev;
    if (delta > 0) {
      return 'New Personal Best! +$delta% over previous best ($prev%)';
    }
    if (delta == 0) {
      return 'Matched your previous best ($prev%)';
    }
    return 'Previous best: $prev% ($delta% difference)';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final eval = evaluation;
    final missedQuestions = _missedQuestions();
    final questionById = <String, QuizQuestion>{
      for (final q in questions) q.id: q,
    };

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
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Card(
                key: const Key('results_summary_card'),
                color: colors.primaryContainer.withValues(alpha: 0.55),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: <Widget>[
                      Icon(
                        Icons.emoji_events_outlined,
                        size: 48,
                        color: colors.primary,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$score / $total',
                        key: const Key('results_score_text'),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$_accuracyPercent% Accuracy',
                        key: const Key('results_accuracy_text'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: <Widget>[
                          Chip(
                            key: const Key('results_xp_chip'),
                            avatar: Icon(Icons.bolt, size: 16, color: colors.primary),
                            label: Text(
                              eval != null ? eval.formattedXp : '+0 XP',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                          Chip(
                            key: const Key('results_duration_chip'),
                            avatar: const Icon(Icons.timer_outlined, size: 16),
                            label: Text(
                              eval != null ? eval.formattedDuration : '00:00',
                            ),
                          ),
                          if (eval != null)
                            Chip(
                              avatar: const Icon(
                                Icons.local_fire_department_outlined,
                                size: 16,
                              ),
                              label: Text('Max Streak ${eval.maxAnswerStreak}'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        key: const Key('results_previous_best_banner'),
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surface.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _previousBestSummary(),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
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
                      .map((b) => BadgeChip(title: b.title, unlocked: true))
                      .toList(),
                ),
              ],
              if (missedQuestions.isNotEmpty && appState != null) ...<Widget>[
                const SizedBox(height: 16),
                FilledButton.tonalIcon(
                  key: const Key('results_retry_missed_button'),
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) => QuizRunnerScreen(
                          appState: appState!,
                          title: 'Retry Missed Questions',
                          categoryId: eval?.attempt.categoryId ?? 'all',
                          mode: QuizMode.mistakesReview,
                          questions: missedQuestions,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.replay_circle_filled_outlined),
                  label: Text(
                    'Retry Missed Questions (${missedQuestions.length})',
                  ),
                ),
              ],
              if (eval != null && eval.attempt.answers.isNotEmpty) ...<Widget>[
                const SizedBox(height: 18),
                Text(
                  'Answer Review (${eval.attempt.answers.length})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                ...eval.attempt.answers.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final record = entry.value;
                  final q = questionById[record.questionId];
                  final userAnswer = record.selectedIndex != null &&
                          q != null &&
                          record.selectedIndex! < q.options.length
                      ? q.options[record.selectedIndex!]
                      : (record.wasSkipped ? 'Timed Out / Skipped' : 'Option ${record.selectedIndex}');
                  final correctAnswer = q != null
                      ? q.correctAnswer
                      : 'Option ${record.correctIndex}';

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      key: Key('answer_review_tile_${record.questionId}'),
                      child: ExpansionTile(
                        leading: Icon(
                          record.isCorrect
                              ? Icons.check_circle_outline
                              : Icons.cancel_outlined,
                          color: record.isCorrect
                              ? colors.primary
                              : colors.error,
                        ),
                        title: Text(
                          q?.prompt ?? 'Question ${idx + 1}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          record.isCorrect
                              ? 'Correct • ${QuizEngine.formatSeconds(record.timeSpentSeconds)}'
                              : 'Your answer: $userAnswer',
                        ),
                        childrenPadding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 14),
                        children: <Widget>[
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Correct Answer: $correctAnswer',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if (q != null) ...<Widget>[
                                  const SizedBox(height: 6),
                                  Text(
                                    q.explanation,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
              const SizedBox(height: 16),
              FilledButton.icon(
                key: const Key('results_done_button'),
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
