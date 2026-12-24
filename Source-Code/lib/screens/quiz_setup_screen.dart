import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../models/quiz_attempt.dart';
import '../models/quiz_question.dart';
import '../services/quiz_engine.dart';
import 'quiz_runner_screen.dart';

/// Quiz configuration screen allowing learners to select category or Mixed,
/// Practice / Timed / Mistakes Review mode, difficulty level, and question
/// count (10, 20, or 30).
class QuizSetupScreen extends StatefulWidget {
  const QuizSetupScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<QuizSetupScreen> createState() => _QuizSetupScreenState();
}

class _QuizSetupScreenState extends State<QuizSetupScreen> {
  static const List<int> questionCounts = <int>[10, 20, 30];

  String _selectedCategoryId = 'all';
  QuizMode _selectedMode = QuizMode.practice;
  QuizDifficulty? _selectedDifficulty;
  int _selectedCount = 10;

  List<QuizQuestion> _matchingPool() {
    return QuizEngine().filterQuestions(
      categoryId: _selectedCategoryId,
      difficulty: _selectedDifficulty,
      mode: _selectedMode,
      mistakeBankIds: widget.appState.mistakeBankIds,
    );
  }

  void _startQuiz() {
    final session = widget.appState.buildQuizSession(
      categoryId: _selectedCategoryId,
      difficulty: _selectedDifficulty,
      mode: _selectedMode,
      limit: _selectedCount,
    );

    if (session.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No matching questions found for this filter. Try another category or mode.',
          ),
        ),
      );
      return;
    }

    String title = 'Mixed Heritage Quiz';
    if (_selectedCategoryId != 'all') {
      final matches = widget.appState.categories.where(
        (c) => c.id == _selectedCategoryId,
      );
      if (matches.isNotEmpty) {
        title = matches.first.title;
      }
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizRunnerScreen(
          appState: widget.appState,
          title: title,
          categoryId: _selectedCategoryId,
          mode: _selectedMode,
          difficultyFilter: _selectedDifficulty,
          questions: session,
          perQuestionSeconds: _selectedMode == QuizMode.timed
              ? widget.appState.timerDurationSeconds
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final pool = _matchingPool();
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
          key: const Key('quiz_setup_mode_selector'),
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
              ? '${_selectedMode.description} ($mistakeCount saved in mistake bank)'
              : _selectedMode == QuizMode.timed
                  ? '${_selectedMode.description} (${widget.appState.timerDurationSeconds}s per question)'
                  : _selectedMode.description,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Difficulty Level',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            ChoiceChip(
              key: const Key('difficulty_chip_mixed'),
              label: const Text('Mixed'),
              selected: _selectedDifficulty == null,
              onSelected: (_) => setState(() => _selectedDifficulty = null),
            ),
            ...QuizDifficulty.values.map(
              (diff) => ChoiceChip(
                key: Key('difficulty_chip_${diff.name}'),
                label: Text('${diff.label} (+${diff.baseXp} XP)'),
                selected: _selectedDifficulty == diff,
                onSelected: (_) => setState(() => _selectedDifficulty = diff),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          'Question Count',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          key: const Key('quiz_count_selector'),
          segments: questionCounts
              .map(
                (count) => ButtonSegment<int>(
                  value: count,
                  label: Text('$count Questions'),
                ),
              )
              .toList(),
          selected: <int>{_selectedCount},
          onSelectionChanged: (selection) {
            setState(() => _selectedCount = selection.first);
          },
        ),
        const SizedBox(height: 18),
        Text(
          'Category or Mixed',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          key: const Key('setup_category_all'),
          color: _selectedCategoryId == 'all'
              ? colors.primaryContainer.withValues(alpha: 0.5)
              : null,
          child: ListTile(
            leading: const Icon(Icons.auto_awesome_mosaic_outlined),
            title: const Text('Mixed (All Categories)'),
            subtitle: const Text('Draw questions across all 10 heritage domains'),
            trailing: _selectedCategoryId == 'all'
                ? Icon(Icons.check_circle, color: colors.primary)
                : null,
            onTap: () => setState(() => _selectedCategoryId = 'all'),
          ),
        ),
        const SizedBox(height: 8),
        ...widget.appState.categories.map((category) {
          final isSelected = _selectedCategoryId == category.id;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              key: Key('setup_category_${category.id}'),
              color: isSelected
                  ? colors.primaryContainer.withValues(alpha: 0.5)
                  : null,
              child: ListTile(
                leading: Icon(category.icon),
                title: Text(category.title),
                subtitle: Text(category.region),
                trailing: isSelected
                    ? Icon(Icons.check_circle, color: colors.primary)
                    : null,
                onTap: () => setState(() => _selectedCategoryId = category.id),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        Card(
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: <Widget>[
                Icon(Icons.info_outline, color: colors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    pool.isEmpty
                        ? '0 matching questions available for this filter.'
                        : '${pool.length} matching questions available (session will run ${pool.length < _selectedCount ? pool.length : _selectedCount}).',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          key: const Key('quiz_setup_start_button'),
          onPressed: pool.isEmpty ? null : _startQuiz,
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text('Start ${_selectedMode.label}'),
        ),
      ],
    );
  }
}
