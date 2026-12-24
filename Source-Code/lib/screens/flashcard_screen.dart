import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../models/learning_fact.dart';
import '../widgets/heritage_logo.dart';

/// Spaced-repetition flashcard study screen with flippable study cards,
/// "Got It" and "Review Again" controls, progress indicator, and +15 Bonus XP
/// awarded on deck completion.
class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({
    super.key,
    required this.title,
    required this.facts,
    required this.appState,
  });

  static const int completionBonusXp = 15;

  final String title;
  final List<LearningFact> facts;
  final AppState appState;

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  late List<LearningFact> _queue;
  final Set<String> _masteredIds = <String>{};
  int _reviewAgainCount = 0;
  bool _isFlipped = false;
  bool _bonusAwarded = false;

  @override
  void initState() {
    super.initState();
    _queue = List<LearningFact>.from(widget.facts);
  }

  int get _totalCount => widget.facts.length;
  int get _masteredCount => _masteredIds.length;
  bool get _isCompleted => _totalCount == 0 || _queue.isEmpty;

  double get _progressValue =>
      _totalCount == 0 ? 1.0 : (_masteredCount / _totalCount).clamp(0.0, 1.0);

  void _flipCard() {
    if (_isCompleted) return;
    setState(() => _isFlipped = !_isFlipped);
  }

  Future<void> _markGotIt() async {
    if (_queue.isEmpty) return;
    final current = _queue.removeAt(0);
    _masteredIds.add(current.id);
    _isFlipped = false;

    if (current.topicId.isNotEmpty) {
      await widget.appState.markTopicStudied(current.topicId);
    }

    if (_queue.isEmpty && !_bonusAwarded) {
      _bonusAwarded = true;
      await widget.appState.awardBonusXp(FlashcardScreen.completionBonusXp);
    }

    if (mounted) {
      setState(() {});
    }
  }

  void _markReviewAgain() {
    if (_queue.isEmpty) return;
    final current = _queue.removeAt(0);
    _queue.add(current);
    _reviewAgainCount++;
    setState(() {
      _isFlipped = false;
    });
  }

  void _restartDeck() {
    setState(() {
      _queue = List<LearningFact>.from(widget.facts);
      _masteredIds.clear();
      _reviewAgainCount = 0;
      _isFlipped = false;
      _bonusAwarded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final current = _queue.isNotEmpty ? _queue.first : null;
    final topicId = current?.topicId ?? '';
    final isBookmarked =
        topicId.isNotEmpty && widget.appState.bookmarks.contains(topicId);

    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          size: 30,
          title: widget.title,
          subtitle: _isCompleted
              ? 'Deck Complete'
              : 'Mastered $_masteredCount of $_totalCount',
          showSubtitle: true,
        ),
        actions: <Widget>[
          if (current != null && topicId.isNotEmpty)
            IconButton(
              key: const Key('flashcard_bookmark_button'),
              tooltip: isBookmarked ? 'Remove Bookmark' : 'Bookmark Topic',
              icon: Icon(
                isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              ),
              onPressed: () async {
                await widget.appState.toggleBookmark(topicId);
                if (mounted) setState(() {});
              },
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: _isCompleted
                  ? _buildCompletionView(theme, colors)
                  : _buildStudyView(theme, colors, current!),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStudyView(
    ThemeData theme,
    ColorScheme colors,
    LearningFact current,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Progress: $_masteredCount / $_totalCount mastered',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              'Remaining: ${_queue.length}',
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          key: const Key('flashcard_progress_indicator'),
          value: _progressValue,
        ),
        const SizedBox(height: 18),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: Card(
              key: ValueKey<String>('${current.id}_$_isFlipped'),
              color: _isFlipped
                  ? colors.primaryContainer.withValues(alpha: 0.48)
                  : colors.surfaceContainerLow,
              child: InkWell(
                key: const Key('flashcard_flip_area'),
                borderRadius: BorderRadius.circular(16),
                onTap: _flipCard,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Chip(
                              label: Text(
                                _isFlipped ? 'Answer & Context' : 'Study Card',
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.flip_outlined,
                              size: 18,
                              color: colors.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _isFlipped ? 'Tap to flip front' : 'Tap to flip',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          current.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${current.region} • ${current.era}',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (!_isFlipped) ...<Widget>[
                          Text(
                            current.summary,
                            style: theme.textTheme.titleMedium?.copyWith(
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Tap anywhere on this card to reveal the full historical fact, example, and context.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ] else ...<Widget>[
                          Text(
                            current.factText,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Example',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            current.example,
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Historical Context',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.tertiary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            current.historicalContext,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton.icon(
                key: const Key('flashcard_review_again_button'),
                onPressed: _markReviewAgain,
                icon: const Icon(Icons.replay_outlined),
                label: const Text('Review Again'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                key: const Key('flashcard_got_it_button'),
                onPressed: _markGotIt,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Got It'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompletionView(ThemeData theme, ColorScheme colors) {
    return Card(
      key: const Key('flashcard_completion_card'),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Icon(
              Icons.emoji_events_outlined,
              size: 54,
              color: colors.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Flashcards Deck Complete!',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You mastered all $_totalCount cards'
              '${_reviewAgainCount > 0 ? ' ($_reviewAgainCount spaced reviews)' : ''}.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Chip(
                key: const Key('flashcard_bonus_xp_badge'),
                avatar: Icon(Icons.bolt, color: colors.primary),
                label: const Text(
                  '+15 Bonus XP Earned',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              key: const Key('flashcard_done_button'),
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.check),
              label: const Text('Back to Explore'),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: _restartDeck,
              icon: const Icon(Icons.refresh),
              label: const Text('Study Deck Again'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Backward-compatible alias for [FlashcardScreen].
typedef FlashcardsDeckScreen = FlashcardScreen;
