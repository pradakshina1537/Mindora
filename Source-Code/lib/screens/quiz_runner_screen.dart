import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../models/learning_fact.dart';
import '../models/quiz_attempt.dart';
import '../models/quiz_question.dart';
import '../widgets/feedback_banner.dart';
import '../widgets/heritage_logo.dart';
import 'quiz_results_screen.dart';

/// Interactive quiz gameplay runner with question progress, live streak badge,
/// optional per-question countdown timer, fact clues toggle, and immediate
/// [FeedbackBanner] explanations.
class QuizRunnerScreen extends StatefulWidget {
  const QuizRunnerScreen({
    super.key,
    required this.appState,
    required this.questions,
    required this.mode,
    this.title = 'Mindora Quiz',
    this.subtitle,
    this.categoryId = 'all',
    this.difficultyFilter,
    this.perQuestionSeconds,
  });

  final AppState appState;
  final List<QuizQuestion> questions;
  final QuizMode mode;
  final String title;
  final String? subtitle;
  final String categoryId;
  final QuizDifficulty? difficultyFilter;
  final int? perQuestionSeconds;

  @override
  State<QuizRunnerScreen> createState() => _QuizRunnerScreenState();
}

class _QuizRunnerScreenState extends State<QuizRunnerScreen> {
  final DateTime _startedAt = DateTime.now();
  final List<QuestionAnswerRecord> _records = <QuestionAnswerRecord>[];

  int _currentIndex = 0;
  int _liveStreak = 0;
  int? _selectedOptionIndex;
  FeedbackStatus? _feedbackStatus;
  bool _showClue = false;
  bool _isSubmitting = false;

  Timer? _countdownTimer;
  int _remainingSeconds = 0;
  DateTime _questionStartedAt = DateTime.now();

  bool get _hasTimer =>
      widget.perQuestionSeconds != null && widget.perQuestionSeconds! > 0;

  bool get _hasSubmittedCurrent => _feedbackStatus != null;

  QuizQuestion get _currentQuestion => widget.questions[_currentIndex];

  @override
  void initState() {
    super.initState();
    _startQuestionTimer();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startQuestionTimer() {
    _countdownTimer?.cancel();
    _questionStartedAt = DateTime.now();
    if (!_hasTimer) return;

    _remainingSeconds = widget.perQuestionSeconds!;
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_hasSubmittedCurrent) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remainingSeconds = 0;
          _recordAnswer(selectedIndex: null, timedOut: true);
        });
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  void _recordAnswer({required int? selectedIndex, bool timedOut = false}) {
    if (_hasSubmittedCurrent) return;
    _countdownTimer?.cancel();

    final question = _currentQuestion;
    final isCorrect = !timedOut && question.isCorrectSelection(selectedIndex);
    final elapsed = DateTime.now().difference(_questionStartedAt).inSeconds;
    final timeSpent = _hasTimer
        ? (widget.perQuestionSeconds! - _remainingSeconds)
            .clamp(1, widget.perQuestionSeconds!)
        : elapsed.clamp(1, 600);

    _records.add(
      QuestionAnswerRecord(
        questionId: question.id,
        selectedIndex: selectedIndex,
        correctIndex: question.correctIndex,
        isCorrect: isCorrect,
        difficulty: question.difficulty,
        questionType: question.type,
        timeSpentSeconds: timeSpent,
      ),
    );

    _selectedOptionIndex = selectedIndex;
    if (timedOut) {
      _feedbackStatus = FeedbackStatus.timedOut;
      _liveStreak = 0;
    } else if (isCorrect) {
      _feedbackStatus = FeedbackStatus.correct;
      _liveStreak++;
    } else {
      _feedbackStatus = FeedbackStatus.incorrect;
      _liveStreak = 0;
    }
  }

  void _onSelectOption(int index) {
    if (_hasSubmittedCurrent) return;
    setState(() {
      _recordAnswer(selectedIndex: index);
    });
  }

  Future<void> _onNextOrFinish() async {
    if (_currentIndex < widget.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
        _feedbackStatus = null;
        _showClue = false;
      });
      _startQuestionTimer();
      return;
    }

    setState(() => _isSubmitting = true);
    final attemptId = 'att_${_startedAt.microsecondsSinceEpoch}';
    final previousBest = widget.appState.previousBestAccuracyPercent(
      categoryId: widget.categoryId,
      excludeAttemptId: attemptId,
    );
    final outcome = await widget.appState.recordQuizAnswers(
      attemptId: attemptId,
      mode: widget.mode,
      categoryId: widget.categoryId,
      difficultyFilter: widget.difficultyFilter,
      startedAt: _startedAt,
      completedAt: DateTime.now(),
      timeLimitSeconds: widget.perQuestionSeconds,
      answers: _records,
    );

    if (!mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => QuizResultsScreen(
          score: outcome.evaluation.correctCount,
          total: outcome.evaluation.totalQuestions,
          appState: widget.appState,
          questions: widget.questions,
          evaluation: outcome.evaluation,
          newlyUnlockedBadges: outcome.newlyUnlocked,
          previousBestAccuracyPercent: previousBest,
        ),
      ),
    );
  }

  String _resolveClueText(QuizQuestion question) {
    for (final topic in widget.appState.allTopics) {
      if (topic.id == question.topicId) {
        final LearningFact? firstFact =
            topic.facts.isNotEmpty ? topic.facts.first : null;
        if (firstFact != null) {
          return '${topic.region} (${topic.era}) — ${firstFact.summary}';
        }
        return '${topic.region} (${topic.era}) — ${topic.summary}';
      }
    }
    final meta = <String>[
      if (question.region.isNotEmpty) question.region,
      if (question.era.isNotEmpty) question.era,
    ].join(' • ');
    return meta.isEmpty
        ? 'Focus on the ${question.category.title} era and cultural context.'
        : 'Clue context: $meta (${question.category.title}).';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: HeritageLogo.header(
            size: 30,
            title: widget.title,
            subtitle: widget.subtitle ?? widget.mode.label,
            showSubtitle: true,
          ),
        ),
        body: const Center(
          child: Text('No questions available for this session.'),
        ),
      );
    }

    final question = _currentQuestion;
    final progress = (_currentIndex + 1) / widget.questions.length;
    final isLast = _currentIndex == widget.questions.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          size: 30,
          title: widget.title,
          subtitle: widget.subtitle ?? widget.mode.label,
          showSubtitle: true,
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              key: const Key('quiz_live_streak_badge'),
              avatar: Icon(
                Icons.local_fire_department,
                size: 16,
                color: _liveStreak > 0 ? colors.primary : colors.onSurfaceVariant,
              ),
              label: Text(
                'Streak $_liveStreak',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        'Question ${_currentIndex + 1} of ${widget.questions.length}',
                        key: const Key('quiz_progress_label'),
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (_hasTimer)
                      Chip(
                        key: const Key('quiz_countdown_timer'),
                        avatar: Icon(
                          Icons.timer_outlined,
                          size: 16,
                          color: _remainingSeconds <= 5
                              ? colors.error
                              : colors.primary,
                        ),
                        label: Text(
                          '${_remainingSeconds}s',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _remainingSeconds <= 5
                                ? colors.error
                                : colors.onSurface,
                          ),
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  key: const Key('quiz_progress_bar'),
                  value: progress,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: <Widget>[
                    Chip(
                      label: Text(question.category.title),
                      visualDensity: VisualDensity.compact,
                    ),
                    Chip(
                      label: Text(question.difficulty.label),
                      visualDensity: VisualDensity.compact,
                    ),
                    Chip(
                      label: Text(question.type.label),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          question.prompt,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            key: const Key('quiz_clue_toggle_button'),
                            onPressed: () {
                              setState(() => _showClue = !_showClue);
                            },
                            icon: Icon(
                              _showClue
                                  ? Icons.visibility_off_outlined
                                  : Icons.lightbulb_outline,
                            ),
                            label: Text(_showClue ? 'Hide Clue' : 'Show Clue'),
                          ),
                        ),
                        if (_showClue)
                          Container(
                            key: const Key('quiz_clue_box'),
                            width: double.infinity,
                            margin: const EdgeInsets.only(top: 6),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: colors.secondaryContainer
                                  .withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _resolveClueText(question),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSecondaryContainer,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ...question.options.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final optionText = entry.value;
                  final isSelected = _selectedOptionIndex == idx;
                  final isCorrectOption = idx == question.correctIndex;

                  Color? tileColor;
                  IconData? trailingIcon;
                  if (_hasSubmittedCurrent) {
                    if (isCorrectOption) {
                      tileColor = colors.primaryContainer.withValues(alpha: 0.55);
                      trailingIcon = Icons.check_circle;
                    } else if (isSelected) {
                      tileColor = colors.errorContainer.withValues(alpha: 0.55);
                      trailingIcon = Icons.cancel;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      key: Key('quiz_option_$idx'),
                      color: tileColor,
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 15,
                          child: Text(String.fromCharCode(65 + idx)),
                        ),
                        title: Text(optionText),
                        trailing: trailingIcon != null
                            ? Icon(trailingIcon)
                            : null,
                        onTap: _hasSubmittedCurrent
                            ? null
                            : () => _onSelectOption(idx),
                      ),
                    ),
                  );
                }),
                if (_hasSubmittedCurrent) ...<Widget>[
                  const SizedBox(height: 6),
                  FeedbackBanner(
                    status: _feedbackStatus!,
                    explanation: question.explanation,
                    correctAnswer: question.correctAnswer,
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    key: const Key('quiz_next_button'),
                    onPressed: _isSubmitting ? null : _onNextOrFinish,
                    icon: Icon(
                      isLast ? Icons.flag_outlined : Icons.arrow_forward,
                    ),
                    label: Text(isLast ? 'Finish Quiz' : 'Next Question'),
                  ),
                ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
