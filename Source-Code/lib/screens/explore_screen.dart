import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../models/heritage_topic.dart';
import '../models/learning_fact.dart';
import '../services/quiz_engine.dart';
import '../widgets/daily_spotlight_card.dart';
import '../widgets/heritage_logo.dart';
import '../widgets/topic_card.dart';

/// Heritage exploration screen with live search across topics/facts/eras,
/// category filter chips, [DailySpotlightCard], saved count pill, and a
/// Flashcards Deck launcher.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.appState,
    this.onOpenSaved,
  });

  final AppState appState;
  final VoidCallback? onOpenSaved;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.appState.topicSearchQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LearningFact> _collectDeckFacts(List<HeritageTopic> topics) {
    return topics.expand((t) => t.facts).toList(growable: false);
  }

  void _openFlashcardsDeck(List<LearningFact> facts, {String title = 'Heritage Flashcards'}) {
    if (facts.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FlashcardsDeckScreen(
          title: title,
          facts: facts,
          appState: widget.appState,
        ),
      ),
    );
  }

  void _openTopicDetails(HeritageTopic topic) {
    widget.appState.markTopicStudied(topic.id);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        final theme = Theme.of(context);
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.65,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              children: <Widget>[
                Text(
                  topic.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${topic.region} • ${topic.era}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(topic.summary, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 14),
                if (topic.facts.isNotEmpty)
                  FilledButton.tonalIcon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      _openFlashcardsDeck(
                        topic.facts,
                        title: topic.title,
                      );
                    },
                    icon: const Icon(Icons.style_outlined),
                    label: Text(
                      'Study ${topic.facts.length} Flashcards',
                    ),
                  ),
                const SizedBox(height: 14),
                ...topic.facts.map(
                  (fact) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              fact.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(fact.factText),
                            const SizedBox(height: 8),
                            Text(
                              'Example: ${fact.example}',
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Context: ${fact.historicalContext}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final state = widget.appState;
    final spotlightTopic = state.dailyTopicSpotlight;
    final spotlightFact = state.dailyFactSpotlight;
    final topics = state.filteredTopics;
    final deckFacts = _collectDeckFacts(topics);
    final playerName = state.activeProfile?.displayName ?? 'Heritage Explorer';

    return ListView(
      key: const Key('explore_list_view'),
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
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
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ActionChip(
                  key: const Key('saved_count_pill'),
                  avatar: Icon(
                    Icons.bookmark,
                    size: 16,
                    color: colors.primary,
                  ),
                  label: Text(
                    '${state.bookmarks.length} Saved',
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onPressed: widget.onOpenSaved ??
                      () => state.setBookmarkedOnly(!state.bookmarkedOnly),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          key: const Key('flashcards_deck_launcher'),
          color: colors.secondaryContainer.withValues(alpha: 0.65),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: <Widget>[
                CircleAvatar(
                  backgroundColor: colors.secondary,
                  foregroundColor: colors.onSecondary,
                  child: const Icon(Icons.style_outlined),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Flashcards Deck',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '${deckFacts.length} structured facts ready across ${topics.length} topics',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  key: const Key('launch_flashcards_button'),
                  onPressed: deckFacts.isEmpty
                      ? null
                      : () => _openFlashcardsDeck(deckFacts),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Study Deck'),
                ),
              ],
            ),
          ),
        ),
        if (spotlightFact != null) ...<Widget>[
          const SizedBox(height: 12),
          DailySpotlightCard(
            fact: spotlightFact,
            topic: spotlightTopic,
            isBookmarked: spotlightTopic != null &&
                state.bookmarks.contains(spotlightTopic.id),
            onBookmarkToggle: spotlightTopic == null
                ? null
                : () => state.toggleBookmark(spotlightTopic.id),
            onTap: spotlightTopic == null
                ? null
                : () => _openTopicDetails(spotlightTopic),
          ),
        ],
        const SizedBox(height: 14),
        TextField(
          key: const Key('explore_search_field'),
          controller: _searchController,
          onChanged: (value) {
            state.setTopicSearchQuery(value);
            setState(() {});
          },
          decoration: InputDecoration(
            labelText: 'Search topics, facts, eras, or regions',
            hintText: 'e.g., Petra, 1010 CE, terracotta, Chola',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isEmpty
                ? null
                : IconButton(
                    key: const Key('explore_search_clear'),
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      state.setTopicSearchQuery('');
                      setState(() {});
                    },
                  ),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          key: const Key('explore_category_chips'),
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  key: const Key('category_chip_all'),
                  label: const Text('All'),
                  selected: state.selectedCategoryId == 'all',
                  onSelected: (_) => state.setCategoryFilter('all'),
                ),
              ),
              ...state.categories.map(
                (category) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    key: Key('category_chip_${category.id}'),
                    avatar: Icon(category.icon, size: 16),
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
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Curated Topics (${topics.length})',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (state.topicSearchQuery.trim().isNotEmpty ||
                state.selectedCategoryId != 'all')
              TextButton(
                onPressed: () {
                  _searchController.clear();
                  state.clearTopicFilters();
                  setState(() {});
                },
                child: const Text('Reset Filters'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (topics.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: <Widget>[
                  const Text('No heritage topics match your current filter.'),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {
                      _searchController.clear();
                      state.clearTopicFilters();
                      setState(() {});
                    },
                    child: const Text('Show All Topics'),
                  ),
                ],
              ),
            ),
          )
        else
          ...topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TopicCard(
                topic: topic,
                isBookmarked: state.bookmarks.contains(topic.id),
                isStudied: state.studiedTopics.contains(topic.id),
                onBookmarkToggle: () => state.toggleBookmark(topic.id),
                onMarkStudied: () => state.markTopicStudied(topic.id),
                onTap: () => _openTopicDetails(topic),
              ),
            ),
          ),
      ],
    );
  }
}

/// Interactive flippable Flashcards Deck view launched from [ExploreScreen].
class FlashcardsDeckScreen extends StatefulWidget {
  const FlashcardsDeckScreen({
    super.key,
    required this.title,
    required this.facts,
    required this.appState,
  });

  final String title;
  final List<LearningFact> facts;
  final AppState appState;

  @override
  State<FlashcardsDeckScreen> createState() => _FlashcardsDeckScreenState();
}

class _FlashcardsDeckScreenState extends State<FlashcardsDeckScreen> {
  int _index = 0;
  bool _showAnswer = false;

  void _goTo(int nextIndex) {
    setState(() {
      _index = nextIndex.clamp(0, widget.facts.length - 1);
      _showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final fact = widget.facts[_index];
    final topicId = fact.topicId;
    final isBookmarked =
        topicId.isNotEmpty && widget.appState.bookmarks.contains(topicId);

    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          size: 30,
          title: widget.title,
          subtitle: 'Card ${_index + 1} of ${widget.facts.length}',
          showSubtitle: true,
        ),
        actions: <Widget>[
          if (topicId.isNotEmpty)
            IconButton(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  LinearProgressIndicator(
                    value: (_index + 1) / widget.facts.length,
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: Card(
                      key: Key('flashcard_${fact.id}'),
                      color: _showAnswer
                          ? colors.primaryContainer.withValues(alpha: 0.45)
                          : colors.surfaceContainerLow,
                      child: InkWell(
                        key: const Key('flashcard_flip_area'),
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          if (!_showAnswer && topicId.isNotEmpty) {
                            widget.appState.markTopicStudied(topicId);
                          }
                          setState(() => _showAnswer = !_showAnswer);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Chip(
                                  label: Text(
                                    _showAnswer ? 'Fact & Context' : 'Prompt',
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  fact.title,
                                  style:
                                      theme.textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${fact.region} • ${fact.era}',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: colors.primary,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                if (!_showAnswer) ...<Widget>[
                                  Text(
                                    fact.summary,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 24),
                                  Text(
                                    'Tap card to reveal historical fact & example',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ] else ...<Widget>[
                                  Text(
                                    fact.factText,
                                    style: theme.textTheme.bodyLarge,
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    'Example',
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      color: colors.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(fact.example),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Historical Context',
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      color: colors.tertiary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(fact.historicalContext),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: <Widget>[
                      OutlinedButton.icon(
                        key: const Key('flashcard_prev_button'),
                        onPressed:
                            _index > 0 ? () => _goTo(_index - 1) : null,
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Previous'),
                      ),
                      const Spacer(),
                      FilledButton.icon(
                        key: const Key('flashcard_next_button'),
                        onPressed: _index < widget.facts.length - 1
                            ? () => _goTo(_index + 1)
                            : () => Navigator.of(context).pop(),
                        icon: Icon(
                          _index < widget.facts.length - 1
                              ? Icons.arrow_forward
                              : Icons.check,
                        ),
                        label: Text(
                          _index < widget.facts.length - 1 ? 'Next' : 'Finish',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
